unit Logic;

interface

type

  TLogic = class(TObject, IInterface)
  public
    function QueryInterface(constref IID: TGUID; out Obj): Longint; stdcall;
    function _AddRef: Longint; stdcall;
    function _Release: Longint; stdcall;
  end;

implementation

function TLogic._AddRef: Longint;
begin
  Result := 0;
end;

function TLogic._Release: Longint;
begin
  Result := 0;
end;

function TLogic.QueryInterface(constref IID: TGUID; out Obj): Longint;
begin
  if GetInterface(IID, Obj) then
    Result := 0
  else
    Result := E_NOINTERFACE;
end;

end.
