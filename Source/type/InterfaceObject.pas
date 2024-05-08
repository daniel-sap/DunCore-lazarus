unit InterfaceObject;

interface

type

  TInterfaceObject = class(TObject, IInterface)
  protected
    function QueryInterface(constref IID: TGUID; out Obj): Longint; stdcall;
    function _AddRef: Longint; stdcall;
    function _Release: Longint; stdcall;


  end;

implementation

function TInterfaceObject._AddRef: Longint;
begin
  Result := -1; // If it is 0, it will be problem. It wil destroy it automatically
end;

function TInterfaceObject._Release: Longint;
begin
  Result := -1;  // If it is 0, it will be problem. It wil destroy it automatically
end;

function TInterfaceObject.QueryInterface(constref IID: TGUID; out Obj): Longint;
begin
  if GetInterface(IID, Obj) then begin
    Pointer(Obj) := Self;
    Result := S_OK;
  end
  else
    Result := E_NOINTERFACE;
end;

end.

