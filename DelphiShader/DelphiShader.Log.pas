unit DelphiShader.Log;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.SyncObjs;

type
  TLogLevel = (llInfo, llDebug, llError);

  TLogger = class
  private
    FLogMutex: TCriticalSection;
    FLogDir: string;
    function GetLogFileName: string;
    procedure WriteToLog(const Msg: string);
  public
    constructor Create;
    destructor Destroy; override;
    procedure Log(const Level: TLogLevel; const Msg: string);
  end;

var
  Logger: TLogger;

implementation

{ TLogger }

constructor TLogger.Create;
begin
  inherited;
  FLogMutex := TCriticalSection.Create;
  FLogDir := ExtractFilePath(ParamStr(0)) + 'log';
  if not DirectoryExists(FLogDir) then
    CreateDir(FLogDir);
end;

destructor TLogger.Destroy;
begin
  FLogMutex.Free;
  inherited;
end;

function TLogger.GetLogFileName: string;
begin
  Result := Format('%s\%s.log', [FLogDir, FormatDateTime('yyyy_mm_dd', Now)]);
end;

procedure TLogger.Log(const Level: TLogLevel; const Msg: string);
var
  LevelStr: string;
  TimeStr: string;
  ProcessID: DWORD;
  ThreadID: DWORD;
  AppName: string;
  LogStr: string;
begin
  FLogMutex.Enter;
  try
    case Level of
      llInfo: LevelStr := 'info';
      llDebug: LevelStr := 'debug';
      llError: LevelStr := 'error';
    end;

    TimeStr := FormatDateTime('HH:MM:SS.zzz yyyy/mm/dd', Now);
    ProcessID := GetCurrentProcessId;
    ThreadID := GetCurrentThreadId;
    AppName := ExtractFileName(ParamStr(0));

    LogStr := Format('%s [%d] %d %s %-8s %s', [TimeStr, ProcessID, ThreadID, AppName, LevelStr, Msg]);

    WriteToLog(LogStr);
  finally
    FLogMutex.Leave;
  end;
end;

procedure TLogger.WriteToLog(const Msg: string);
var
  LogFile: TextFile;
  LogFileName: string;
begin
  LogFileName := GetLogFileName;

  if not FileExists(LogFileName) then
    AssignFile(LogFile, LogFileName)
  else
    Append(LogFile);

  try
    Writeln(LogFile, Msg);
    Flush(LogFile);
  finally
    CloseFile(LogFile);
  end;
end;

initialization
  Logger := TLogger.Create;

finalization
  Logger.Free;

end.