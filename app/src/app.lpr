program devpascalstudio;

{$mode objfpc}{$H+}

uses
  Interfaces,
  Forms,
  MainForm;

begin
  RequireDerivedFormResource := False;
  Application.Initialize;
  Application.Title := 'DEV PASCAL Studio';
  Application.CreateForm(TMainForm, MainWindow);
  Application.Run;
end.
