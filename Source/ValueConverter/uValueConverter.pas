unit uValueConverter;

interface

type
  TValueConverter = class
  private
    fFactor: Double;
  public
    function Convert(aValue: Double): Integer;
    function ConvertTo(aValue: Double): Double;
    property Factor: Double read fFactor write fFactor;
  end;

implementation

function TValueConverter.Convert(aValue: Double): Integer;
begin
  Result := Round(aValue * Factor);
end;

function TValueConverter.ConvertTo(aValue: Double): Double;
begin
  Result := aValue * Factor;
end;

end.
 