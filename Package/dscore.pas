{ This file was automatically created by Lazarus. Do not edit!
  This source is only used to compile and install the package.
 }

unit DSCore;

{$warn 5023 off : no warning about unused units}
interface

uses
  AreaLogic, ListAppender, ListElementProperty, ListObjectTypeListener, 
  DoubleLinkedList, DoubleLinkedListDataNode, DoubleLinkedListDataNodeIntf, 
  DoubleLinkedListNode, DoubleLinkedListItem, DoubleMemoryStack, LinkedList, 
  LinkedListNode, ObjectMap, SingleLinkedList, SingleLinkedList2, 
  SingleLinkedListDataNode, SingleLinkedListDataNodeIntf, 
  SingleLinkedListNode, SingleLinkedListNodeIntf, SingleLinkedNode, DSGraph, 
  GraphNode, DuplicatePropertyObject, ModelObjectList, PropertyObject, 
  DuplicateValue, Logic, MultiplyTwoValues, SumTwoValues, EventListener, 
  ObserverIntf, ObserverObjects, uDouble, BubbleSort, LinkedListConquerSort, 
  LinkedListNConquerSort, ListQuickSort, OneElementSort, QuickSort, 
  SingleLinkedList2ConquerSort, Sort, DSBoolean, DSDate, DSDouble, DSType, 
  IntegerType, InterfaceObject, StringType, BitOperator, Cyrillic, IniHelper, 
  VersionInfo, uValueConverter, SingleLinkedListN, StateMachine, MdTokens, 
  Pool, DLinkedList, SLinkedList, LazarusPackageIntf;

implementation

procedure Register;
begin
end;

initialization
  RegisterPackage('DSCore', @Register);
end.
