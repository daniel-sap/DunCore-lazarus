unit TranslateModelResource;

interface

uses
  uTranslate;

type

  TTranslateModelResource = class
  public
    class procedure addToTranslator(aTranslator: TTranslate);
  end;

implementation

uses
  ModelResource;

class procedure TTranslateModelResource.addToTranslator(aTranslator: TTranslate);
begin
  aTranslator.addToResourceList(@ModelResource.cNoLicense, 'ModelResource.cNoLicense');
  aTranslator.addToResourceList(@ModelResource.cProductLicensed  , 'ModelResource.cProductLicensed');
  aTranslator.addToResourceList(@ModelResource.cInvalidLicenseCode  , 'ModelResource.cInvalidLicenseCode');

  aTranslator.addToResourceList(@ModelResource.cDemoVersion      , 'ModelResource.cDemoVersion');
  aTranslator.addToResourceList(@ModelResource.cFileSaveDenied   , 'ModelResource.cFileSaveDenied');
  aTranslator.addToResourceList(@ModelResource.cPrintDenied      , 'ModelResource.cPrintDenied');
  aTranslator.addToResourceList(@ModelResource.cExportDenied     , 'ModelResource.cExportDenied');

  aTranslator.addToResourceList(@ModelResource.cConfigure        , 'ModelResource.cConfigure');
  aTranslator.addToResourceList(@ModelResource.cAskSaveChangesIn , 'ModelResource.cAskSaveChangesIn');
  aTranslator.addToResourceList(@ModelResource.cModified         , 'ModelResource.cModified');

  aTranslator.addToResourceList(@ModelResource.cMeasureDelete, 'ModelResource.cMeasureDelete');
  aTranslator.addToResourceList(@ModelResource.cGroupDelete, 'ModelResource.cGroupDelete');
  aTranslator.addToResourceList(@ModelResource.cAskDeleteObserver, 'ModelResource.cAskDeleteObserver');
  aTranslator.addToResourceList(@ModelResource.cAskDeleteElements, 'ModelResource.cAskDeleteElements');
  aTranslator.addToResourceList(@ModelResource.cErrPolySelected, 'ModelResource.cErrPolySelected');
  aTranslator.addToResourceList(@ModelResource.cErrMirror, 'ModelResource.cErrMirror');
  aTranslator.addToResourceList(@ModelResource.cErrNoDigitizer, 'ModelResource.cErrNoDigitizer');
  aTranslator.addToResourceList(@ModelResource.cErrNoSelectedElements, 'ModelResource.cErrNoSelectedElements');

  aTranslator.addToResourceList(@ModelResource.cErrSelectPart, 'ModelResource.cErrSelectPart');
  aTranslator.addToResourceList(@ModelResource.cErrDartInPart, 'ModelResource.cErrDartInPart');

  aTranslator.addToResourceList(@ModelResource.cClickOnPoint, 'ModelResource.cClickOnPoint');
  aTranslator.addToResourceList(@ModelResource.cErrCornerPoint, 'ModelResource.cErrCornerPoint');
  aTranslator.addToResourceList(@ModelResource.cErrSeamLinePoly, 'ModelResource.cErrSeamLinePoly');
  aTranslator.addToResourceList(@ModelResource.cClickOnPt, 'ModelResource.cClickOnPt');
  aTranslator.addToResourceList(@ModelResource.cErrSamePt, 'ModelResource.cErrSamePt');

  aTranslator.addToResourceList(@ModelResource.cErrLineBezierClick, 'ModelResource.cErrLineBezierClick');
  aTranslator.addToResourceList(@ModelResource.cErrChooseOtherElement, 'ModelResource.cErrChooseOtherElement');
  aTranslator.addToResourceList(@ModelResource.cErrNoCommonPoint, 'ModelResource.cErrNoCommonPoint');
  // Parts
  aTranslator.addToResourceList(@ModelResource.cSelectPart, 'ModelResource.cSelectPart');
  aTranslator.addToResourceList(@ModelResource.cAskPieceDelete, 'ModelResource.cAskPieceDelete');
  aTranslator.addToResourceList(@ModelResource.cNewPartName, 'ModelResource.cNewPartName');
  aTranslator.addToResourceList(@ModelResource.cErrDuplicatePartName, 'ModelResource.cErrDuplicatePartName');

  //
  aTranslator.addToResourceList(@ModelResource.cVersion, 'ModelResource.cVersion');
  aTranslator.addToResourceList(@ModelResource.cBase, 'ModelResource.cBase');
  aTranslator.addToResourceList(@ModelResource.cErrDeleteBaseSize, 'ModelResource.cErrDeleteBaseSize');
  aTranslator.addToResourceList(@ModelResource.cAskSizeDelete, 'ModelResource.cAskSizeDelete');
  aTranslator.addToResourceList(@ModelResource.cNewSize, 'ModelResource.cNewSize');
  aTranslator.addToResourceList(@ModelResource.cErrEqualDartAndTransfPt, 'ModelResource.cErrEqualDartAndTransfPt');
  aTranslator.addToResourceList(@ModelResource.cErrLastPointSameAsFirst, 'ModelResource.cErrLastPointSameAsFirst');
  aTranslator.addToResourceList(@ModelResource.cErrAddPointOnPoint, 'ModelResource.cErrAddPointOnPoint');

  aTranslator.addToResourceList(@ModelResource.cErrPointNoCon, 'ModelResource.cErrPointNoCon');
  aTranslator.addToResourceList(@ModelResource.cErrPointConOtherPoint, 'ModelResource.cErrPointConOtherPoint');
  aTranslator.addToResourceList(@ModelResource.cErrPointHasCon, 'ModelResource.cErrPointHasCon');
  aTranslator.addToResourceList(@ModelResource.cPointIsAlreadySelected, 'ModelResource.cPointIsAlreadySelected');

  aTranslator.addToResourceList(@ModelResource.cErrChoosePoint, 'ModelResource.cErrChoosePoint');
  aTranslator.addToResourceList(@ModelResource.cColumnSizeName, 'ModelResource.cColumnSizeName');
  aTranslator.addToResourceList(@ModelResource.cColumnValueName, 'ModelResource.cColumnValueName');
  aTranslator.addToResourceList(@ModelResource.cColumnPrevSize, 'ModelResource.cColumnPrevSize');
  aTranslator.addToResourceList(@ModelResource.cColumnOffsetName, 'ModelResource.cColumnOffsetName');
  aTranslator.addToResourceList(@ModelResource.cColumnDifference, 'ModelResource.cColumnDifference');
  aTranslator.addToResourceList(@ModelResource.cColumnValue1, 'ModelResource.cColumnValue1');
  aTranslator.addToResourceList(@ModelResource.cColumnValue2, 'ModelResource.cColumnValue2');
  aTranslator.addToResourceList(@ModelResource.cErrFieldEmpty, 'ModelResource.cErrFieldEmpty');
  aTranslator.addToResourceList(@ModelResource.cPoint, 'ModelResource.cPoint');
  aTranslator.addToResourceList(@ModelResource.cRelationTextDistanceBetween, 'ModelResource.cRelationTextDistanceBetween');
  aTranslator.addToResourceList(@ModelResource.cAnd, 'ModelResource.cAnd');
  aTranslator.addToResourceList(@ModelResource.cRelationTextSumOf, 'ModelResource.cRelationTextSumOf');

  aTranslator.addToResourceList(@ModelResource.cRelationLies, 'ModelResource.cRelationLies');
  aTranslator.addToResourceList(@ModelResource.cRelationPoint, 'ModelResource.cRelationPoint');
  aTranslator.addToResourceList(@ModelResource.cRelationVerticallyTo, 'ModelResource.cRelationVerticallyTo');
  aTranslator.addToResourceList(@ModelResource.cRelationHorizontallyTo, 'ModelResource.cRelationHorizontallyTo');
  aTranslator.addToResourceList(@ModelResource.cRelationInTheMiddle, 'ModelResource.cRelationInTheMiddle');
  aTranslator.addToResourceList(@ModelResource.cRelationOnTheLine, 'ModelResource.cRelationOnTheLine');
  aTranslator.addToResourceList(@ModelResource.cRelationOnPerpendicular, 'ModelResource.cRelationOnPerpendicular');
  aTranslator.addToResourceList(@ModelResource.cRelationAtDistance, 'ModelResource.cRelationAtDistance');
  aTranslator.addToResourceList(@ModelResource.cRelationOf, 'ModelResource.cRelationOf');
  aTranslator.addToResourceList(@ModelResource.cRelationOnBisector, 'ModelResource.cRelationOnBisector');
  aTranslator.addToResourceList(@ModelResource.cRelationThrougSides, 'ModelResource.cRelationThrougSides');
  aTranslator.addToResourceList(@ModelResource.cAskDeleteRelation, 'ModelResource.cAskDeleteRelation');

  aTranslator.addToResourceList(@ModelResource.cErrChooseElement, 'ModelResource.cErrChooseElement');
  aTranslator.addToResourceList(@ModelResource.cEnterTextHere, 'ModelResource.cEnterTextHere');

  aTranslator.addToResourceList(@ModelResource.cSettingsCommon, 'ModelResource.cSettingsCommon');
  aTranslator.addToResourceList(@ModelResource.cSettingsWorkArea, 'ModelResource.cSettingsWorkArea');
  aTranslator.addToResourceList(@ModelResource.cSettingsDraw, 'ModelResource.cSettingsDraw');
  aTranslator.addToResourceList(@ModelResource.cSettingsPieces, 'ModelResource.cSettingsPieces');
  aTranslator.addToResourceList(@ModelResource.cSettingsPlot, 'ModelResource.cSettingsPlot');
  aTranslator.addToResourceList(@ModelResource.cSettingsCut, 'ModelResource.cSettingsCut');
  aTranslator.addToResourceList(@ModelResource.cSettingsDigitizer, 'ModelResource.cSettingsDigitizer');
  aTranslator.addToResourceList(@ModelResource.cSettingsShortcut, 'ModelResource.cSettingsShortcut');
  aTranslator.addToResourceList(@ModelResource.cSettingsView, 'ModelResource.cSettingsView');

  aTranslator.addToResourceList(@ModelResource.cAll, 'ModelResource.cAll');
  aTranslator.addToResourceList(@ModelResource.cErrSecondConnectionOfType, 'ModelResource.cErrSecondConnectionOfType');
  aTranslator.addToResourceList(@ModelResource.cErrPointConMore2, 'ModelResource.cErrPointConMore2');

  aTranslator.addToResourceList(@ModelResource.cPointNameInvalidChar, 'ModelResource.cPointNameInvalidChar');
  aTranslator.addToResourceList(@ModelResource.sDuplicatePointName, 'ModelResource.sDuplicatePointName');
  aTranslator.addToResourceList(@ModelResource.cBand, 'ModelResource.cBand');
  aTranslator.addToResourceList(@ModelResource.cErrNeedSizesToGrade, 'ModelResource.cErrNeedSizesToGrade');
  aTranslator.addToResourceList(@ModelResource.cAskBackupFileOpen, 'ModelResource.cAskBackupFileOpen');
  aTranslator.addToResourceList(@ModelResource.cErrUnsupportedFileFormat, 'ModelResource.cErrUnsupportedFileFormat');
  aTranslator.addToResourceList(@ModelResource.cErrFileRead, 'ModelResource.cErrFileRead');
  aTranslator.addToResourceList(@ModelResource.cErrNewerFileOpen, 'ModelResource.cErrNewerFileOpen');

end;

end.
