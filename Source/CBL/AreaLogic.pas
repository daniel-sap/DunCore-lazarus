unit AreaLogic;

interface



type

  TAreaLogic = class
  public
    class function getScale(area1Start, area1End: Double; area2Length: Integer): Double;
  end;

implementation

// Calculates scale to match the part of area 2 to area 1
class function TAreaLogic.getScale(area1Start, area1End: Double; area2Length: Integer): Double;
begin
  Result := (area1End - area1Start) / area2Length;
end;

end.
