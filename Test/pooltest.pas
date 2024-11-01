unit PoolTest;

{$mode delphi}

interface

uses
  Classes, SysUtils, TestFramework, Pool;

type

  { TPoolTestItem }

  TPoolTestItem = class
  private
    fNext: TPoolTestItem;
  published
    property Next: TPoolTestItem read fNext write fNext;
  end;

  TTestPool = class(TPool<TPoolTestItem>)
  public
    function createInstance: TPoolTestItem; override;
  end;

  { TPoolTest }

  TPoolTest= class(TTestCase)
  private
    fPool: TPool<TPoolTestItem>;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure test_getOne_noCached;
    procedure test_returnToPool_one;
    procedure test_getOne_oneCached;
  end;

implementation

{ TTestPool }

function TTestPool.createInstance: TPoolTestItem;
begin
  Result := TPoolTestItem.Create();
end;

procedure TPoolTest.SetUp;
begin
  fPool := TTestPool.Create();
end;

procedure TPoolTest.TearDown;
begin
  freeAndNil(fPool);
end;

procedure TPoolTest.test_getOne_noCached;
var
  item: TPoolTestItem;
begin
  item := fPool.getOne();
  AssertNotNull('It should return a valid item', item);
  item.Free;
end;

procedure TPoolTest.test_returnToPool_one;
var
  item: TPoolTestItem;
  resItem: TPoolTestItem;
begin
  item := fPool.getOne();
  fPool.returnToPool(item);
  resItem := fPool.First;
  AssertSame('First item in the pool should be the returned one', item, resItem);
end;

procedure TPoolTest.test_getOne_oneCached;
var
  item: TPoolTestItem;
  resItem: TPoolTestItem;
begin
  item := fPool.getOne();
  fPool.returnToPool(item);
  resItem := fPool.getOne();
  AssertSame('It should return the same item from pool', item, resItem);
  item.Free;
end;

initialization
  RegisterTest(TPoolTest.Suite);
end.

