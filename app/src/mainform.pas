unit MainForm;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ComCtrls, StdCtrls,
  ExtCtrls, Menus, Process;

type
  TMainForm = class(TForm)
  private
    FEditor: TMemo;
    FOutput: TMemo;
    FStatus: TStatusBar;
    FCurrentFile: string;
    FCompilerPath: string;
    FLastExecutable: string;
    FDirty: Boolean;
    procedure BuildInterface;
    procedure BuildMenus;
    procedure AddMenuItem(AParent: TMenuItem; const ACaption: string;
      AHandler: TNotifyEvent);
    procedure NewFile(Sender: TObject);
    procedure OpenFile(Sender: TObject);
    procedure SaveFile(Sender: TObject);
    procedure SaveFileAs(Sender: TObject);
    procedure ExitApp(Sender: TObject);
    procedure HandleCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure EditorChanged(Sender: TObject);
    procedure CompileCurrent(Sender: TObject);
    procedure RunLastBuild(Sender: TObject);
    procedure CompilerSettings(Sender: TObject);
    procedure ShowAbout(Sender: TObject);
    procedure AppendOutput(const S: string);
    procedure UpdateCaption;
    function SaveCurrentFile: Boolean;
    function ConfirmDiscardChanges: Boolean;
    function ExecuteCommand(const Executable: string; Args: TStrings;
      const WorkingDirectory: string; out OutputText: string;
      out ExitCode: Integer): Boolean;
    function CurrentOutputPath: string;
  public
    constructor Create(AOwner: TComponent); override;
  end;

var
  MainWindow: TMainForm;

implementation

constructor TMainForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCompilerPath := 'fpc';
  FCurrentFile := '';
  FLastExecutable := '';
  FDirty := False;
  Width := 1100;
  Height := 760;
  Position := poScreenCenter;
  BuildInterface;
  BuildMenus;
  OnCloseQuery := @HandleCloseQuery;
  UpdateCaption;
end;

procedure TMainForm.BuildInterface;
var
  Toolbar, EditorPanel, OutputPanel: TPanel;
  Header: TLabel;
  Button: TButton;
begin
  Caption := 'DEV PASCAL Studio';
  Color := clBtnFace;

  Toolbar := TPanel.Create(Self);
  Toolbar.Parent := Self;
  Toolbar.Align := alTop;
  Toolbar.Height := 48;
  Toolbar.BevelOuter := bvNone;
  Toolbar.Caption := '';

  Button := TButton.Create(Self);
  Button.Parent := Toolbar;
  Button.SetBounds(8, 8, 76, 30);
  Button.Caption := 'New';
  Button.OnClick := @NewFile;

  Button := TButton.Create(Self);
  Button.Parent := Toolbar;
  Button.SetBounds(90, 8, 76, 30);
  Button.Caption := 'Open';
  Button.OnClick := @OpenFile;

  Button := TButton.Create(Self);
  Button.Parent := Toolbar;
  Button.SetBounds(172, 8, 76, 30);
  Button.Caption := 'Save';
  Button.OnClick := @SaveFile;

  Button := TButton.Create(Self);
  Button.Parent := Toolbar;
  Button.SetBounds(260, 8, 100, 30);
  Button.Caption := 'Compile';
  Button.OnClick := @CompileCurrent;

  Button := TButton.Create(Self);
  Button.Parent := Toolbar;
  Button.SetBounds(368, 8, 76, 30);
  Button.Caption := 'Run';
  Button.OnClick := @RunLastBuild;

  EditorPanel := TPanel.Create(Self);
  EditorPanel.Parent := Self;
  EditorPanel.Align := alClient;
  EditorPanel.BevelOuter := bvNone;
  EditorPanel.Caption := '';

  Header := TLabel.Create(Self);
  Header.Parent := EditorPanel;
  Header.Align := alTop;
  Header.Height := 28;
  Header.Layout := tlCenter;
  Header.Caption := '  PASCAL SOURCE';
  Header.Font.Style := [fsBold];

  FEditor := TMemo.Create(Self);
  FEditor.Parent := EditorPanel;
  FEditor.Align := alClient;
  FEditor.ScrollBars := ssBoth;
  FEditor.WordWrap := False;
  FEditor.WantTabs := True;
  FEditor.Font.Name := 'Monospace';
  FEditor.Font.Size := 11;
  FEditor.Lines.Text :=
    'program HelloPascal;' + LineEnding +
    '' + LineEnding +
    'begin' + LineEnding +
    '  WriteLn(''Hello from DEV PASCAL Studio!'');' + LineEnding +
    'end.';
  FEditor.OnChange := @EditorChanged;

  OutputPanel := TPanel.Create(Self);
  OutputPanel.Parent := Self;
  OutputPanel.Align := alBottom;
  OutputPanel.Height := 190;
  OutputPanel.BevelOuter := bvLowered;
  OutputPanel.Caption := '';

  Header := TLabel.Create(Self);
  Header.Parent := OutputPanel;
  Header.Align := alTop;
  Header.Height := 26;
  Header.Layout := tlCenter;
  Header.Caption := '  BUILD / RUN OUTPUT';
  Header.Font.Style := [fsBold];

  FOutput := TMemo.Create(Self);
  FOutput.Parent := OutputPanel;
  FOutput.Align := alClient;
  FOutput.ReadOnly := True;
  FOutput.ScrollBars := ssAutoBoth;
  FOutput.WordWrap := False;
  FOutput.Font.Name := 'Monospace';
  FOutput.Font.Size := 9;

  FStatus := TStatusBar.Create(Self);
  FStatus.Parent := Self;
  FStatus.SimplePanel := True;
  FStatus.SimpleText := 'Ready | Free Pascal compiler: fpc';
end;

procedure TMainForm.AddMenuItem(AParent: TMenuItem; const ACaption: string;
  AHandler: TNotifyEvent);
var
  Item: TMenuItem;
begin
  Item := TMenuItem.Create(Self);
  Item.Caption := ACaption;
  if Assigned(AHandler) then
    Item.OnClick := AHandler;
  AParent.Add(Item);
end;

procedure TMainForm.BuildMenus;
var
  MainMenuBar: TMainMenu;
  FileMenu, BuildMenu, ToolsMenu, HelpMenu: TMenuItem;
begin
  MainMenuBar := TMainMenu.Create(Self);
  Menu := MainMenuBar;

  FileMenu := TMenuItem.Create(Self);
  FileMenu.Caption := '&File';
  MainMenuBar.Items.Add(FileMenu);
  AddMenuItem(FileMenu, '&New', @NewFile);
  AddMenuItem(FileMenu, '&Open...', @OpenFile);
  AddMenuItem(FileMenu, '&Save', @SaveFile);
  AddMenuItem(FileMenu, 'Save &As...', @SaveFileAs);
  AddMenuItem(FileMenu, 'E&xit', @ExitApp);

  BuildMenu := TMenuItem.Create(Self);
  BuildMenu.Caption := '&Build';
  MainMenuBar.Items.Add(BuildMenu);
  AddMenuItem(BuildMenu, '&Compile', @CompileCurrent);
  AddMenuItem(BuildMenu, '&Run Last Build', @RunLastBuild);

  ToolsMenu := TMenuItem.Create(Self);
  ToolsMenu.Caption := '&Tools';
  MainMenuBar.Items.Add(ToolsMenu);
  AddMenuItem(ToolsMenu, 'Compiler Settings...', @CompilerSettings);

  HelpMenu := TMenuItem.Create(Self);
  HelpMenu.Caption := '&Help';
  MainMenuBar.Items.Add(HelpMenu);
  AddMenuItem(HelpMenu, 'About DEV PASCAL Studio', @ShowAbout);
end;

procedure TMainForm.UpdateCaption;
var
  DisplayName: string;
begin
  if FCurrentFile <> '' then
    DisplayName := ExtractFileName(FCurrentFile)
  else
    DisplayName := 'Untitled';
  if FDirty then
    DisplayName := DisplayName + ' *';
  Caption := DisplayName + ' — DEV PASCAL Studio';
end;

procedure TMainForm.EditorChanged(Sender: TObject);
begin
  FDirty := True;
  UpdateCaption;
end;

procedure TMainForm.NewFile(Sender: TObject);
begin
  if not ConfirmDiscardChanges then
    Exit;
  FEditor.Clear;
  FCurrentFile := '';
  FLastExecutable := '';
  FDirty := False;
  UpdateCaption;
  FStatus.SimpleText := 'New source file';
end;

procedure TMainForm.OpenFile(Sender: TObject);
var
  D: TOpenDialog;
begin
  D := TOpenDialog.Create(Self);
  try
    D.Filter := 'Pascal source (*.pas;*.pp;*.p)|*.pas;*.pp;*.p|All files|*.*';
    if D.Execute then
    begin
      if not ConfirmDiscardChanges then
        Exit;
      try
        FEditor.Lines.LoadFromFile(D.FileName);
        FCurrentFile := ExpandFileName(D.FileName);
        FLastExecutable := '';
        FDirty := False;
        UpdateCaption;
        FStatus.SimpleText := 'Opened ' + FCurrentFile;
      except
        on E: Exception do
          MessageDlg('Could not open file: ' + E.Message, mtError, [mbOK], 0);
      end;
    end;
  finally
    D.Free;
  end;
end;

function TMainForm.SaveCurrentFile: Boolean;
begin
  Result := False;
  if FCurrentFile = '' then
  begin
    SaveFileAs(nil);
    Exit(FCurrentFile <> '');
  end;

  try
    FEditor.Lines.SaveToFile(FCurrentFile);
    FDirty := False;
    UpdateCaption;
    FStatus.SimpleText := 'Saved ' + FCurrentFile;
    Result := True;
  except
    on E: Exception do
      MessageDlg('Could not save file: ' + E.Message, mtError, [mbOK], 0);
  end;
end;

function TMainForm.ConfirmDiscardChanges: Boolean;
begin
  Result := True;
  if not FDirty then
    Exit;
  Result := MessageDlg('There are unsaved changes. Discard them?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes;
end;

procedure TMainForm.SaveFile(Sender: TObject);
begin
  SaveCurrentFile;
end;

procedure TMainForm.SaveFileAs(Sender: TObject);
var
  D: TSaveDialog;
begin
  D := TSaveDialog.Create(Self);
  try
    D.Filter := 'Pascal source (*.pas)|*.pas|Pascal include (*.pp)|*.pp|All files|*.*';
    D.DefaultExt := 'pas';
    if FCurrentFile <> '' then
      D.FileName := FCurrentFile
    else
      D.FileName := 'program.pas';

    if D.Execute then
    begin
      FCurrentFile := ExpandFileName(D.FileName);
      SaveCurrentFile;
    end;
  finally
    D.Free;
  end;
end;

procedure TMainForm.ExitApp(Sender: TObject);
begin
  Close;
end;

procedure TMainForm.HandleCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := ConfirmDiscardChanges;
end;

procedure TMainForm.AppendOutput(const S: string);
begin
  FOutput.Lines.Add(S);
  FOutput.SelStart := Length(FOutput.Text);
end;

function TMainForm.ExecuteCommand(const Executable: string; Args: TStrings;
  const WorkingDirectory: string; out OutputText: string;
  out ExitCode: Integer): Boolean;
var
  P: TProcess;
  Buffer: array[0..4095] of Byte;
  Count: LongInt;
  Chunk: string;
begin
  Result := False;
  OutputText := '';
  ExitCode := -1;
  P := TProcess.Create(nil);
  try
    P.Executable := Executable;
    P.Parameters.Assign(Args);
    if WorkingDirectory <> '' then
      P.CurrentDirectory := WorkingDirectory;
    P.Options := [poUsePipes, poWaitOnExit, poStderrToOutPut];

    try
      P.Execute;
      while P.Output.NumBytesAvailable > 0 do
      begin
        Count := P.Output.Read(Buffer, SizeOf(Buffer));
        if Count > 0 then
        begin
          SetString(Chunk, PAnsiChar(@Buffer[0]), Count);
          OutputText := OutputText + Chunk;
        end;
      end;
      ExitCode := P.ExitStatus;
      Result := True;
    except
      on E: Exception do
      begin
        OutputText := 'Unable to start "' + Executable + '": ' + E.Message;
        ExitCode := -1;
      end;
    end;
  finally
    P.Free;
  end;
end;

function TMainForm.CurrentOutputPath: string;
begin
  if FCurrentFile = '' then
    Exit('');
  Result := ChangeFileExt(FCurrentFile, '.build');
end;

procedure TMainForm.CompileCurrent(Sender: TObject);
var
  Args: TStringList;
  OutputText, OutputFile: string;
  ExitCode: Integer;
begin
  if not SaveCurrentFile then
  begin
    MessageDlg('Save the Pascal source file before compiling.',
      mtInformation, [mbOK], 0);
    Exit;
  end;
  if FCurrentFile = '' then
    Exit;

  OutputFile := CurrentOutputPath;
  FLastExecutable := '';
  FOutput.Clear;
  AppendOutput('Compiler: ' + FCompilerPath);
  AppendOutput('Source: ' + FCurrentFile);
  AppendOutput('----------------------------------------');

  Args := TStringList.Create;
  try
    Args.Add('-o' + OutputFile);
    Args.Add(FCurrentFile);
    Screen.Cursor := crHourGlass;
    try
      if ExecuteCommand(FCompilerPath, Args, ExtractFileDir(FCurrentFile),
        OutputText, ExitCode) then
      begin
        if OutputText <> '' then
          FOutput.Lines.Text := FOutput.Lines.Text + OutputText;
        AppendOutput('----------------------------------------');
        if ExitCode = 0 then
        begin
          FLastExecutable := OutputFile;
          AppendOutput('BUILD SUCCESSFUL');
          FStatus.SimpleText := 'Build successful';
        end
        else
        begin
          AppendOutput('BUILD FAILED (exit code ' + IntToStr(ExitCode) + ')');
          FStatus.SimpleText := 'Build failed';
        end;
      end
      else
        AppendOutput(OutputText);
    finally
      Screen.Cursor := crDefault;
    end;
  finally
    Args.Free;
  end;
end;

procedure TMainForm.RunLastBuild(Sender: TObject);
var
  Args: TStringList;
  OutputText: string;
  ExitCode: Integer;
begin
  if (FLastExecutable = '') or (not FileExists(FLastExecutable)) then
  begin
    MessageDlg('Compile the current source successfully before running it.',
      mtInformation, [mbOK], 0);
    Exit;
  end;

  Args := TStringList.Create;
  try
    FOutput.Clear;
    AppendOutput('Running: ' + FLastExecutable);
    AppendOutput('----------------------------------------');
    if ExecuteCommand(FLastExecutable, Args, ExtractFileDir(FLastExecutable),
      OutputText, ExitCode) then
    begin
      if OutputText <> '' then
        FOutput.Lines.Text := FOutput.Lines.Text + OutputText;
      AppendOutput('----------------------------------------');
      AppendOutput('Program exit code: ' + IntToStr(ExitCode));
      FStatus.SimpleText := 'Program finished';
    end
    else
      AppendOutput(OutputText);
  finally
    Args.Free;
  end;
end;

procedure TMainForm.CompilerSettings(Sender: TObject);
var
  S: string;
begin
  S := FCompilerPath;
  if InputQuery('Compiler Settings', 'Free Pascal compiler executable:', S) then
  begin
    if Trim(S) <> '' then
      FCompilerPath := Trim(S);
    FStatus.SimpleText := 'Compiler executable: ' + FCompilerPath;
  end;
end;

procedure TMainForm.ShowAbout(Sender: TObject);
begin
  MessageDlg('DEV PASCAL Studio' + LineEnding +
    'Version 0.1.0 — Native IDE foundation' + LineEnding +
    'Built with Free Pascal and Lazarus LCL.',
    mtInformation, [mbOK], 0);
end;

end.
