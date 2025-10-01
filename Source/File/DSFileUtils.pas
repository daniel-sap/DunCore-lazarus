unit DSFileUtils;

interface

const

  {$IFDEF WINDOWS}
  FOLDER_SEPARATOR = '\';
  {$ELSE}
  FOLDER_SEPARATOR = '/';
  {$ENDIF}

implementation

end.
