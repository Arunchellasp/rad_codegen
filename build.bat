@echo off

if not exist build mkdir build
if not exist sample\generated mkdir sample\generated

pushd build
cl /Zi /nologo ..\code\codegen.c
popd

pushd sample
pushd generated
..\..\build\codegen.exe ..\
popd
popd
