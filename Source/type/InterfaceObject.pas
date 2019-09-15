unit InterfaceObject;

{$mode delphiunicode}

interface

type

  TInterfaceObject = class(TObject, IInterface)
  protected
    function QueryInterface(constref IID: TGUID; out Obj): longint; stdcall;
    function _AddRef: integer; stdcall;
    function _Release: integer; stdcall;


  end;

implementation

function TInterfaceObject._AddRef: integer;
begin
  Result := -1; // If it is 0, it will be problem. It wil destroy it automatically
end;

function TInterfaceObject._Release: integer;
begin
  Result := -1;  // If it is 0, it will be problem. It wil destroy it automatically
end;

function TInterfaceObject.QueryInterface(constref IID: TGUID; out Obj): longint;
begin
  if GetInterface(IID, Obj) then begin
    Pointer(Obj) := Self;
    Result := S_OK;
  end
  else
    Result := E_NOINTERFACE;
end;

end.

