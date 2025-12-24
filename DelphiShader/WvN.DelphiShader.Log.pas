unit WvN.DelphiShader.Log;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, System.SyncObjs, System.IOUtils;

type
  TLogLevel = (llInfo, llDebug, llError);

procedure LogInfo(const Msg: string);
procedure LogDebug(const Msg: string);
procedure LogError(const Msg: string);
function GetLogFilePath(const ADate: TDateTime): string;

implementation

var
  LogCS: TCriticalSection;

function GetLogFilePath(const ADate: TDateTime): string;
var
  LogDir: string;
  FileName: string;
begin
  LogDir := TPath.GetDirectoryName(ParamStr(0)) + '\log';
  TDirectory.CreateDirectory(LogDir);
  FileName := Format('%s_%s_%s.log', [
    FormatDateTime('yyyy', ADate),
    FormatDateTime('mm', ADate),
    FormatDateTime('dd', ADate)
  ]);
  Result := LogDir + '\' + FileName;
end;

procedure WriteLog(const Msg: string; Level: TLogLevel);
var
  LogFile: TFileStream;
  LogPath: string;
  LogLine: string;
  LevelStr: string;
  ProcessID: DWORD;
  ThreadID: DWORD;
  NowTime: TDateTime;
begin
  LogCS.Acquire;
  try
    NowTime := Now;
    ProcessID := GetCurrentProcessId;
    ThreadID := GetCurrentThreadId;
    case Level of
      llInfo: LevelStr := 'info   ';
      llDebug: LevelStr := 'debug  ';
      llError: LevelStr := 'error  ';
    end;
    LogLine := Format('%s %s [%d] %d %s %s %s'#13#10, [
      FormatDateTime('hh:nn:ss.zzz', NowTime),
      FormatDateTime('yyyy/mm/dd', NowTime),
      ProcessID,
      ThreadID,
      TPath.GetFileName(ParamStr(0)),
      LevelStr,
      Msg
    ]);
    LogPath := GetLogFilePath(NowTime);
    if TFile.Exists(LogPath) then
      LogFile := TFileStream.Create(LogPath, fmOpenWrite or fmShareDenyWrite)
    else
      LogFile := TFileStream.Create(LogPath, fmCreate or fmShareDenyWrite);
    try
      LogFile.Seek(0, soEnd);
      LogFile.WriteBuffer(PChar(LogLine)^, Length(LogLine));
    finally
      LogFile.Free;
    end;
  finally
    LogCS.Release;
  end;
end;

procedure LogInfo(const Msg: string);
begin
  WriteLog(Msg, llInfo);
end;

procedure LogDebug(const Msg: string);
begin
  WriteLog(Msg, llDebug);
end;

procedure LogError(const Msg: string);
begin
  WriteLog(Msg, llError);
end;

initialization
  LogCS := TCriticalSection.Create;

finalization
  LogCS.Free;

end.