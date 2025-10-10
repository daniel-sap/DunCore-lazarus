{ This file was automatically created by Lazarus. Do not edit!
  This source is only used to compile and install the package.
 }

unit DunCore;

{$warn 5023 off : no warning about unused units}
interface

uses
  AreaLogic, ListAppender, ListElementProperty, ListObjectTypeListener, 
  DoubleLinkedList, DoubleLinkedListDataNode, DoubleLinkedListDataNodeIntf, 
  DoubleLinkedListNode, DoubleMemoryStack, LinkedList, LinkedListNode, 
  ObjectMap, SingleLinkedList, SingleLinkedList2, SingleLinkedListDataNode, 
  SingleLinkedListDataNodeIntf, SingleLinkedListNode, 
  SingleLinkedListNodeIntf, SingleLinkedNode, DSGraph, GraphNode, 
  DuplicatePropertyObject, ModelObjectList, PropertyObject, DuplicateValue, 
  Logic, MultiplyTwoValues, SumTwoValues, EventListener, ObserverIntf, 
  ObserverObjects, uDouble, BubbleSort, LinkedListConquerSort, 
  LinkedListNConquerSort, ListQuickSort, OneElementSort, QuickSort, 
  SingleLinkedList2ConquerSort, Sort, DSBoolean, DSDate, DSDouble, DSType, 
  IntegerType, InterfaceObject, StringType, BitOperator, Cyrillic, IniHelper, 
  uValueConverter, SingleLinkedListN, StateMachine, MdTokens, Pool, 
  SLinkedList, DLinkedList, DoubleLinkedListItem, DataPool, DSFileUtils, 
  DunStreamReader, DunStreamWriter, LazarusPackageIntf;

implementation

procedure Register;
begin
end;

initialization
  RegisterPackage('DunCore', @Register);
end.
