unit MainForm;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ComCtrls, StdCtrls,
  ExtCtrls, Menus, Process, Buttons, SynEdit, SynHighlighterPas;

type
  TMainForm = class(TForm)
  private
    FEditor: TSynEdit;
    FPascalHighlighter: TSynFreePascalSyn;
    FOutput: TMemo;
    FExplorer: TTreeView;
    FStatus: TStatusBar;
    FCurrentFile: string;
    FWorkspace: string;
    FCompilerPath: string;
    FLastExecutable: string;
    FDirty: Boolean;
    procedure BuildInterface;
    procedure BuildMenus;
    procedure AddMenuItem(Parent: TMenuItem; const Caption: string;
      Handler: TNotifyEvent);
    procedure NewFile(Sender: TObject);
    procedure OpenFile(Sender: TObject);
    procedure SaveFile(Sender: TObject);
    procedure SaveFileAs(Sender: TObject);
    procedure OpenWorkspace(Sender: TObject);
    procedure RefreshWorkspace(Sender: TObject);
    procedure ExitApp(Sender: TObject);
    procedure HandleCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure RefreshExplorer;
    procedure ExplorerDblClick(Sender: TObject);
    procedure EditorChanged(Sender: TObject);
    procedure CompileCurrent(Sender: TObject);
    procedure RunLastBuild(Sender: TObject);
    procedure CompilerSettings(Sender: TObject);
    procedure ShowAbout(Sender: TObject);
    procedure AppendOutput(const S: string);
    function SaveCurrentFile: Boolean;
    function ConfirmDiscardChanges: Boolean;
    function ExecuteCommand(const Executable: string; Args: TStrings;
      out OutputText: string; out ExitCode: Integer): Boolean;
    function CurrentOutputPath: string;
    procedure UpdateCaption;
  public
    constructor Create(AOwner: TComponent); override;
  end;

var
  MainForm: TMainForm;

implementation

constructor TMainForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCompilerPath := 'fpc';
  FWorkspace := GetCurrentDir;
  Width := 1180;
  Height := 760;
  Position := poScreenCenter;
  BuildInterface;
  BuildMenus;
  OnCloseQuery := @HandleCloseQuery;
  RefreshExplorer;
  UpdateCaption;
end;

procedure TMainForm.BuildInterface;
var
  LeftPanel, CenterPanel, EditorPanel, OutputPanel, Toolbar: TPanel;
  Btn: TButton;
begin
  Color := clBtnFace;

  Toolbar := TPanel.Create(Self);
  Toolbar.Parent := Self;
  Toolbar.Align := alTop;
  Toolbar.Height := 42;
  Toolbar.BevelOuter := bvNone;

  Btn := TButton.Create(Self);
  Btn.Parent := Toolbar;
  Btn.SetBounds(8, 7, 82, 28);
  Btn.Caption := 'New';
  Btn.OnClick := @NewFile;

  Btn := TButton.Create(Self);
  Btn.Parent := Toolbar;
  Btn.SetBounds(96, 7, 82, 28);
  Btn.Caption := 'Open';
  Btn.OnClick := @OpenFile;

  Btn := TButton.Create(Self);
  Btn.Parent := Toolbar;
  Btn.SetBounds(184, 7, 82, 28);
  Btn.Caption := 'Save';
  Btn.OnClick := @SaveFile;

  Btn := TButton.Create(Self);
  Btn.Parent := Toolbar;
  Btn.SetBounds(278, 7, 100, 28);
  Btn.Caption := 'Compile';
  Btn.OnClick := @CompileCurrent;

  Btn := TButton.Create(Self);
  Btn.Parent := Toolbar;
  Btn.SetBounds(384, 7, 82, 28);
  Btn.Caption := 'Run';
  Btn.OnClick := @RunLastBuild;

  LeftPanel := TPanel.Create(Self);
  LeftPanel.Parent := Self;
  LeftPanel.Align := alLeft;
  LeftPanel.Width := 245;
  LeftPanel.Caption := '';
  LeftPanel.BevelOuter := bvLowered;

  with TLabel.Create(Self) do
  begin
    Parent := LeftPanel;
    Align := alTop;
    Height := 28;
    Caption := '  PROJECT EXPLORER';
    Layout := tlCenter;
    Font.Style := [fsBold];
  end;

  FExplorer := TTreeView.Create(Self);
  FExplorer.Parent := LeftPanel;
  FExplorer.Align := alClient;
  FExplorer.ReadOnly := True;
  FExplorer.OnDblClick := @ExplorerDblClick;
  FExplorer.BorderSpacing.Around := 4;

  CenterPanel := TPanel.Create(Self);
  CenterPanel.Parent := Self;
  CenterPanel.Align := alClient;
  CenterPanel.BevelOuter := bvNone;
  CenterPanel.Caption := '';

  EditorPanel := TPanel.Create(Self);
  EditorPanel.Parent := CenterPanel;
  EditorPanel.Align := alClient;
  EditorPanel.Caption := '';
  EditorPanel.BevelOuter := bvNone;

  with TLabel.Create(Self) do
  begin
    Parent := EditorPanel;
    Align := alTop;
    Height := 26;
    Caption := '  SOURCE EDITOR';
    Layout := tlCenter;
    Font.Style := [fsBold];
  end;

  FPascalHighlighter := TSynFreePascalSyn.Create(Self);

  FEditor := TSynEdit.Create(Self);
  FEditor.Parent := EditorPanel;
  FEditor.Align := alClient;
  FEditor.ScrollBars := ssBoth;
  FEditor.WordWrap := False;
  FEditor.Font.Name := 'DejaVu Sans Mono';
  FEditor.Font.Size := 11;
  FEditor.Gutter.ShowLineNumbers := True;
  FEditor.Highlighter := FPascalHighlighter;
  FEditor.Lines.Text := 'program HelloPascal;' + LineEnding +
    '' + LineEnding +
    'begin' + LineEnding +
    '  WriteLn(''Hello from DEV PASCAL Studio!'');' + LineEnding +
    'end.';
  FEditor.OnChange := @EditorChanged;

  OutputPanel := TPanel.Create(Self);
  OutputPanel.Parent := CenterPanel;
  OutputPanel.Align := alBottom;
  OutputPanel.Height := 190;
  OutputPanel.Caption := '';
  OutputPanel.BevelOuter := bvLowered;

  with TLabel.Create(Self) do
  begin
    Parent := OutputPanel;
    Align := alTop;
    Height := 25;
    Caption := '  BUILD / RUN OUTPUT';
    Layout := tlCenter;
    Font.Style := [fsBold];
  end;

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
  FStatus.SimpleText := 'Ready | Free Pascal compiler: checking on first build';
end;

procedure TMainForm.AddMenuItem(Parent: TMenuItem; const Caption: string;
  Handler: TNotifyEvent);
var
  Item: TMenuItem;
begin
  Item := TMenuItem.Create(Self);
  Item.Caption := Caption;
  if Assigned(Handler) then
    Item.OnClick := Handler;
  Parent.Add(Item);
end;

procedure TMainForm.BuildMenus;
var
  MainMenuBar, FileMenu, ProjectMenu, BuildMenu, ToolsMenu, HelpMenu: TMenuItem;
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
  AddMenuItem(FileMenu, 'Open &Workspace...', @OpenWorkspace);
  AddMenuItem(FileMenu, 'E&xit', @ExitApp);

  ProjectMenu := TMenuItem.Create(Self);
  ProjectMenu.Caption := '&Project';
  MainMenuBar.Items.Add(ProjectMenu);
  AddMenuItem(ProjectMenu, 'Refresh Explorer', @RefreshWorkspace);

  BuildMenu := TMenuItem.Create(Self);
  BuildMenu.Caption := '&Build';
  MainMenuBar.Items.Add(BuildMenu);
  AddMenuItem(BuildMenu, '&Compile Current File', @CompileCurrent);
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
    D.InitialDir := FWorkspace;
    if D.Execute then
    begin
      if not ConfirmDiscardChanges then
        Exit;
      FEditor.Lines.LoadFromFile(D.FileName);
      FCurrentFile := D.FileName;
      FWorkspace := ExtractFileDir(D.FileName);
      FDirty := False;
      RefreshExplorer;
      UpdateCaption;
      FStatus.SimpleText := 'Opened ' + FCurrentFile;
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

procedure TMainForm.HandleCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := ConfirmDiscardChanges;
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
    D.InitialDir := FWorkspace;
    if D.Execute then
    begin
      FCurrentFile := D.FileName;
      SaveCurrentFile;
      FWorkspace := ExtractFileDir(FCurrentFile);
      RefreshExplorer;
    end;
  finally
    D.Free;
  end;
end;

procedure TMainForm.RefreshWorkspace(Sender: TObject);
begin
  RefreshExplorer;
end;

procedure TMainForm.ExitApp(Sender: TObject);
begin
  Close;
end;

procedure TMainForm.OpenWorkspace(Sender: TObject);
var
  D: TSelectDirectoryDialog;
begin
  D := TSelectDirectoryDialog.Create(Self);
  try
    D.Title := 'Choose a Pascal project/workspace folder';
    D.InitialDir := FWorkspace;
    if D.Execute then
    begin
      if not ConfirmDiscardChanges then
        Exit;
      FWorkspace := D.FileName;
      RefreshExplorer;
      FStatus.SimpleText := 'Workspace: ' + FWorkspace;
    end;
  finally
    D.Free;
  end;
end;

procedure TMainForm.RefreshExplorer;
var
  Root, Node: TTreeNode;
  SR: TSearchRec;
begin
  FExplorer.Items.BeginUpdate;
  try
    FExplorer.Items.Clear;
    Root := FExplorer.Items.Add(nil, ExtractFileName(FWorkspace));
    Root.Data := nil;
    if FindFirst(IncludeTrailingPathDelimiter(FWorkspace) + '*',
      faAnyFile, SR) = 0 then
    begin
      repeat
        if (SR.Name <> '.') and (SR.Name <> '..') then
        begin
          if (SR.Attr and faDirectory) = 0 then
          begin
            Node := FExplorer.Items.AddChild(Root, SR.Name);
            Node.Data := nil;
          end;
        end;
      until FindNext(SR) <> 0;
      FindClose(SR);
    end;
    Root.Expand(False);
  finally
    FExplorer.Items.EndUpdate;
  end;
end;

procedure TMainForm.ExplorerDblClick(Sender: TObject);
var
  Node: TTreeNode;
  Candidate: string;
begin
  Node := FExplorer.Selected;
  if (Node = nil) or (Node.Parent = nil) then
    Exit;
  Candidate := IncludeTrailingPathDelimiter(FWorkspace) + Node.Text;
  if FileExists(Candidate) then
  begin
    if not ConfirmDiscardChanges then
      Exit;
    FEditor.Lines.LoadFromFile(Candidate);
    FCurrentFile := Candidate;
    FDirty := False;
    UpdateCaption;
    FStatus.SimpleText := 'Opened ' + Candidate;
  end;
end;

procedure TMainForm.AppendOutput(const S: string);
begin
  FOutput.Lines.Add(S);
  FOutput.SelStart := Length(FOutput.Text);
end;

function TMainForm.ExecuteCommand(const Executable: string; Args: TStrings;
  out OutputText: string; out ExitCode: Integer): Boolean;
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
    if FCurrentFile <> '' then
      P.CurrentDirectory := ExtractFileDir(FCurrentFile);
    P.Options := [poUsePipes, poStderrToOutPut];
    try
      P.Execute;
      while P.Running do
      begin
        while P.Output.NumBytesAvailable > 0 do
        begin
          Count := P.Output.Read(Buffer, SizeOf(Buffer));
          if Count > 0 then
          begin
            SetString(Chunk, PAnsiChar(@Buffer[0]), Count);
            OutputText := OutputText + Chunk;
          end;
        end;
        Application.ProcessMessages;
        Sleep(10);
      end;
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
        OutputText := 'Unable to start "' + Executable + '": ' + E.Message;
    end;
  finally
    P.Free;
  end;
end;

function TMainForm.CurrentOutputPath: string;
begin
  if FCurrentFile = '' then
    Exit('');
  Result := ChangeFileExt(FCurrentFile, '');
  Result := Result + '.build';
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
  if not FileExists(FCurrentFile) then
    Exit;

  OutputFile := CurrentOutputPath;
  FLastExecutable := OutputFile;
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
      if ExecuteCommand(FCompilerPath, Args, OutputText, ExitCode) then
      begin
        if OutputText <> '' then
          FOutput.Lines.Text := FOutput.Lines.Text + OutputText;
        AppendOutput('----------------------------------------');
        if ExitCode = 0 then
        begin
          AppendOutput('BUILD SUCCESSFUL');
          FStatus.SimpleText := 'Build successful';
        end
        else
        begin
          AppendOutput('BUILD FAILED (exit code ' + IntToStr(ExitCode) + ')');
          FStatus.SimpleText := 'Build failed';
          FLastExecutable := '';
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
    if ExecuteCommand(FLastExecutable, Args, OutputText, ExitCode) then
    begin
      if OutputText <> '' then
        FOutput.Lines.AddStrings(Explode(OutputText, LineEnding));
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
