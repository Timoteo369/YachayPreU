import {before,after,test} from 'node:test';
import {readFile} from 'node:fs/promises';
import {initializeTestEnvironment,assertFails,assertSucceeds} from '@firebase/rules-unit-testing';
import {doc,getDoc,setDoc,updateDoc,deleteDoc,collection,getDocs,serverTimestamp} from 'firebase/firestore';

let env;
before(async()=>{
  if(process.env.FIRESTORE_EMULATOR_HOST!=='127.0.0.1:8080') throw Error('Se requiere Firestore local');
  env=await initializeTestEnvironment({
    projectId:'demo-yachaypreu',
    firestore:{host:'127.0.0.1',port:8080,rules:await readFile('firestore.rules','utf8')},
  });
  await env.clearFirestore();
});
after(async()=>await env?.cleanup());
const cliente=uid=>env.authenticatedContext(uid,{firebase:{sign_in_provider:'password'}}).firestore();
const datos=uid=>({uid,alias:'Estudiante',role:'estudiante',createdAt:serverTimestamp()});

test('crear y leer perfil propio',async()=>{
  const propio=doc(cliente('uno'),'users/uno');
  await assertSucceeds(setDoc(propio,datos('uno')));
  await assertSucceeds(getDoc(propio));
});
test('rechazar rol elevado, UID falso, campos inválidos y fecha manipulada',async()=>{
  const propio=doc(cliente('dos'),'users/dos');
  for(const cambio of [{role:'administrador'},{uid:'otro'},{extra:true},{alias:42},{alias:'  '},{alias:'a'.repeat(81)},{createdAt:0}]){
    await assertFails(setDoc(propio,{...datos('dos'),...cambio}));
  }
});
test('impedir cambiar rol, sustituir perfil o eliminarlo',async()=>{
  const propio=doc(cliente('tres'),'users/tres');
  await assertSucceeds(setDoc(propio,datos('tres')));
  await assertFails(updateDoc(propio,{role:'administrador'}));
  await assertFails(setDoc(propio,datos('tres')));
  await assertFails(deleteDoc(propio));
});
test('aislamiento entre cuentas, sin sesión y sin listados',async()=>{
  const db=cliente('cuatro');
  await assertFails(getDoc(doc(db,'users/uno')));
  await assertFails(setDoc(doc(db,'users/cinco'),datos('cinco')));
  await assertFails(getDoc(doc(env.unauthenticatedContext().firestore(),'users/uno')));
  await assertFails(getDocs(collection(db,'users')));
});
test('denegar subcolecciones y catálogo futuro',async()=>{
  const db=cliente('seis');
  await assertFails(getDoc(doc(db,'users/seis/favorites/item')));
  await assertFails(setDoc(doc(db,'courses/item'),{publicado:true}));
});
