program DSCoreTest;

{$mode objfpc}{$H+}

uses
  Interfaces, Forms, GUITestRunner, SLinkedListTest, PoolTest;

{$R *.res}

begin
  Application.Initialize;
  RunRegisteredTests;
end.

