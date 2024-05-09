unit Logic;

interface

type

  TLogic = class(TObject, IInterface)
  public
    function QueryInterface({$IFDEF FPC_HAS_CONSTREF}constref{$ELSE}const{$ENDIF} iid : tguid;out obj) : longint;{$IFNDEF WINDOWS}cdecl{$ELSE}stdcall{$ENDIF};
    function _AddRef : longint;{$IFNDEF WINDOWS}cdecl{$ELSE}stdcall{$ENDIF};
    function _Release : longint;{$IFNDEF WINDOWS}cdecl{$ELSE}stdcall{$ENDIF};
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
