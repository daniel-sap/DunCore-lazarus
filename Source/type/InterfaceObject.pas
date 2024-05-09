unit InterfaceObject;

interface

type

  TInterfaceObject = class(TObject, IInterface)
  protected
    function QueryInterface({$IFDEF FPC_HAS_CONSTREF}constref{$ELSE}const{$ENDIF} iid : tguid;out obj) : longint;{$IFNDEF WINDOWS}cdecl{$ELSE}stdcall{$ENDIF};
    function _AddRef : longint;{$IFNDEF WINDOWS}cdecl{$ELSE}stdcall{$ENDIF};
    function _Release : longint;{$IFNDEF WINDOWS}cdecl{$ELSE}stdcall{$ENDIF};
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

