unit ControlBinding;

{$mode delphiunicode}

interface

uses
  PropertyObject, Controls;

type

  TControlBinding = class
  private

  public
    PropertyObject: TPropertyObject;
    PropertyName: string;
    Control: TControl;
    canMapToProperty: Boolean;
    canMapToControl: Boolean;
    constructor create(aPropertyObject: TPropertyObject; aPropertyName: string; aControl: TControl);
    procedure mapToProperty(); virtual;
    procedure mapToControl(); virtual;
  end;

implementation

constructor TControlBinding.create(aPropertyObject: TPropertyObject; aPropertyName: string; aControl: TControl);
begin
  PropertyObject := aPropertyObject;
  PropertyName := aPropertyName;
  Control := aControl;
  canMapToProperty := True;
  canMapToControl := True;
end;

procedure TControlBinding.mapToControl;
begin

end;

procedure TControlBinding.mapToProperty;
begin

end;

end.
