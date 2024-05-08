unit EventListener;

interface

uses
  Rtti;

type

  TEventListener = class
  private
    fObj: TObject;
    fListenerMethodName: string;
  public
    function getListenerMethod: TRttiMethod;
    property Obj: TObject read fObj write fObj;
    property ListenerMethodName: string read fListenerMethodName write fListenerMethodName;

  end;

implementation


function TEventListener.getListenerMethod: TRttiMethod;
var
  context: TRttiContext;
begin
  context := TRttiContext.Create();
  try
    Result := context.GetType(fObj.ClassType).GetMethod(fListenerMethodName);
  finally
    context.Free;
  end;
end;

end.
