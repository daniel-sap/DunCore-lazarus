unit LinkedListNode;

{$mode delphiunicode}

interface

type

  TLinkedListItem<T: class> = class
  private
    fNext: TLinkedListItem<T>;
    fPrev: TLinkedListItem<T>;
    fData: T;
    fOwnsData: Boolean;
  public
    constructor Create(); virtual;
    destructor Destroy(); override;
    property Next: TLinkedListItem<T> read fNext write fNext;
    property Prev: TLinkedListItem<T> read fPrev write fPrev;
    property Data: T read fData write fData;
    property OwnsData: Boolean read fOwnsData write fOwnsData;
  end;

implementation

constructor TLinkedListItem<T>.Create;
begin
  fOwnsData := false;
  fNext := nil;
  fPrev := nil;
end;

destructor TLinkedListItem<T>.Destroy;
begin
  if (OwnsData) then
    fData.Free;
  inherited;
end;

end.
