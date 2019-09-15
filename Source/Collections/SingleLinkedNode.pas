unit SingleLinkedNode;

{$mode delphiunicode}

interface

type

  TSingleLinkedNode<T: class> = class
  private
    fNext: TSingleLinkedNode<T>;
    fData: T;
    fOwnsData: Boolean;
  public
    constructor Create(); virtual;
    destructor Destroy(); override;
    property Next: TSingleLinkedNode<T> read fNext write fNext;
    property Data: T read fData write fData;
    property OwnsData: Boolean read fOwnsData write fOwnsData;
  end;

implementation

constructor TSingleLinkedNode<T>.Create;
begin
  fOwnsData := false;
  fNext := nil;
end;

destructor TSingleLinkedNode<T>.Destroy;
begin
  if (OwnsData) then
    fData.Free;
  inherited;
end;

end.
