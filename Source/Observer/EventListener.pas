unit EventListener;

{$mode delphiunicode}

interface

uses
  TypInfo;

type

  TEventListener = class
  private
    fObj: TObject;
    fListenerMethodName: string;
  public
    function getListenerMethod: TMethod;
    property Obj: TObject read fObj write fObj;
    property ListenerMethodName: string read fListenerMethodName write fListenerMethodName;

  end;

implementation


function TEventListener.getListenerMethod: TMethod;
//var
//  context: TRttiContext;
begin
//  context := TRttiContext.Create();
  try
//    Result := context.GetType(fObj.ClassType).GetMethod(fListenerMethodName);
  finally
//    context.Free;
  end;
end;

end.
