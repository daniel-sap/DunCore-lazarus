unit BindingManager;

interface

uses
  ControlBinding, Generics.Collections;

type

  TBindingManager = class
  private
    bindings: TList<TControlBinding>;

  public
    constructor create(); virtual;
    destructor destroy(); override;

    procedure addBinding(aBinding: TControlBinding);
    procedure mapToProperty;
    procedure mapToControl();
  end;

implementation

uses
  SysUtils;

constructor TBindingManager.create;
begin
  bindings := TList<TControlBinding>.Create;
end;

destructor TBindingManager.destroy;
begin
  FreeAndNil(bindings);
  inherited;
end;

procedure TBindingManager.addBinding(aBinding: TControlBinding);
begin
  bindings.Add(aBinding);
end;

procedure TBindingManager.mapToControl;
var
  binding: TControlBinding;
begin
  for binding in bindings do begin
    if binding.canMapToControl then
      binding.mapToControl();
  end;
end;

procedure TBindingManager.mapToProperty;
var
  binding: TControlBinding;
begin
  for binding in bindings do begin
    if binding.canMapToProperty then
      binding.mapToProperty();
  end;
end;

end.
