unit SLinkedListTest;

{$mode delphi}

interface

uses
  Classes, TestFramework, SLinkedList;

type

  TSLinkedListTestItem = class
  private
    fNext: TSLinkedListTestItem;
  published
    property Next: TSLinkedListTestItem read fNext write fNext;
  end;

  { TSLinkedListTest }

  TSLinkedListTest = class(TTestCase)
  private
    fSLinkedList: TSLinkedList<TSLinkedListTestItem>;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure test_add_first;
    procedure test_add_second;
    procedure test_addAfter;
    procedure test_extractFirst_oneItem;
    procedure test_extractFirst_twoItems;
    procedure test_extractOneAfter_twoItems;

    procedure test_isEmpty_new;
    procedure test_isEmpty_afterExtractFirst;
  end;

implementation

uses
  SysUtils;

procedure TSLinkedListTest.SetUp;
begin
  fSLinkedList := TSLinkedList<TSLinkedListTestItem>.Create();
end;

procedure TSLinkedListTest.TearDown;
begin
  freeAndNil(fSLinkedList);
end;

procedure TSLinkedListTest.test_add_first;
var
  item: TSLinkedListTestItem;
  checkItem: TSLinkedListTestItem;
begin
  item := TSLinkedListTestItem.Create();
  fSLinkedList.add(item);
  checkItem := fSLinkedList.First;

  AssertSame('First must be the same as added item', item, checkItem);
  CheckTrue(fSLinkedList.isOne(), 'After add only one item should be in the list');
end;

procedure TSLinkedListTest.test_add_second;
var
  item1: TSLinkedListTestItem;
  item2: TSLinkedListTestItem;
  checkItem: TSLinkedListTestItem;
begin
  item1 := TSLinkedListTestItem.Create();
  fSLinkedList.add(item1);
  item2 := TSLinkedListTestItem.Create();
  fSLinkedList.add(item2);
  checkItem := fSLinkedList.First;

  AssertSame('First must be the same as last added item', item2, checkItem);
  AssertSame('item2.Next should be the same as item1', item1, item2.Next);
end;

procedure TSLinkedListTest.test_addAfter;
begin

end;

procedure TSLinkedListTest.test_extractFirst_oneItem;
var
  item: TSLinkedListTestItem;
  checkItem: TSLinkedListTestItem;
begin
  item := TSLinkedListTestItem.Create();
  fSLinkedList.add(item);
  checkItem := fSLinkedList.extractFirst();

  AssertNull('First must be Null after extracting', fSLinkedList.First);
  AssertSame('Extracted item should be the same as added', item, checkItem);
  AssertNull('Item.Next should be Null', item.Next);
end;

procedure TSLinkedListTest.test_extractFirst_twoItems;
var
  item1: TSLinkedListTestItem;
  item2: TSLinkedListTestItem;
  checkItem: TSLinkedListTestItem;
begin
  item1 := TSLinkedListTestItem.Create();
  fSLinkedList.add(item1);
  item2 := TSLinkedListTestItem.Create();
  fSLinkedList.add(item2);
  checkItem := fSLinkedList.extractFirst();

  AssertSame('Extracted item should be the same as added', item2, checkItem);
  AssertNull('Extracted item.Next should be Null', item2.Next);
  AssertSame('First must be the same as first added item', item1, fSLinkedList.First);
end;

procedure TSLinkedListTest.test_extractOneAfter_twoItems;
var
  item1: TSLinkedListTestItem;
  item2: TSLinkedListTestItem;
  checkItem: TSLinkedListTestItem;
begin
  item2 := TSLinkedListTestItem.Create();
  fSLinkedList.add(item2);

  item1 := TSLinkedListTestItem.Create();
  fSLinkedList.add(item1);

  checkItem := fSLinkedList.extractOneAfter(item1);

  AssertSame('Extracted item should be the same as item2', item2, checkItem);
  AssertNull('Extracted item.Next should be Null', item2.Next);
  AssertSame('First must be the same as item1', item1, fSLinkedList.First);
  CheckTrue(fSLinkedList.isOne(), 'After extraction only one item should left');
end;

procedure TSLinkedListTest.test_isEmpty_new;
var
  res: Boolean;
begin
  res := fSLinkedList.isEmpty();

  AssertTrue('After creating new list it should be empty', res);
end;

procedure TSLinkedListTest.test_isEmpty_afterExtractFirst;
var
  item: TSLinkedListTestItem;
  res: Boolean;
begin
  item := TSLinkedListTestItem.Create();
  fSLinkedList.add(item);
  item := fSLinkedList.extractFirst();
  res := fSLinkedList.isEmpty();

  AssertTrue('After extracting first and only item the list should be empty', res);
  item.Free;
end;

initialization
  RegisterTest(TSLinkedListTest.Suite);
end.

