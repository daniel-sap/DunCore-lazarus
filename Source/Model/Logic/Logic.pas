unit Logic;

{$mode delphiunicode}

interface

type

  TLogic = class(TObject, IInterface)
  protected
    function QueryInterface(constref IID: TGUID; out Obj): Longint; StdCall;
    function _AddRef: LongInt; stdcall;
    function _Release: LongInt; stdcall;
  end;

implementation

function TLogic._AddRef: LongInt;
begin
  Result := 0;
end;

function TLogic._Release: LongInt;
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
