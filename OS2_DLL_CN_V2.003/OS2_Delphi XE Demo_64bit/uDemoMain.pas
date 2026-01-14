unit uDemoMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, ComCtrls, Buttons;

type
  TfrmDemoMain = class(TForm)
    lbl1: TLabel;
    lbl2: TLabel;
    cbb2: TComboBox;
    cbb1: TComboBox;
    btn1: TButton;
    btn2: TButton;
    NeoNumLED: TLabel;
    weightStatus: TPanel;
    flayPan: TPanel;
    zeroPan: TPanel;
    btnClear: TButton;
    btndeTare: TButton;
    mmo1: TMemo;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl6: TLabel;
    lbl5: TLabel;
    lbl8: TLabel;
    lbl7: TLabel;
    stat1: TStatusBar;
    Button1: TButton;
    Edit1: TEdit;
    Button6: TButton;
    Button7: TButton;
    Edit2: TEdit;
    Label1: TLabel;
    procedure btn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure btndeTareClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
  private
    { Private declarations }
    blnTare:Boolean;   //如果是主动协议读取皮重时则不回调OP信息
    strTareUnit:string;
  public
    { Public declarations }
  end;

var
  frmDemoMain: TfrmDemoMain;
  isCanTare : Boolean;


  procedure __Config(Retrycnt,TimeOut:Integer;Debug:Boolean;
         ErrorInfo,RecInfo,opboxInfo,leadinfo,IS1Info,PotInfo:Pointer);stdcall;external 'SensorDll.dll';
  function __Open(CommName:PAnsiChar;BaudRate:Integer):Boolean;stdcall;external 'SensorDll.dll';
  function __Close:Boolean;stdcall;external 'SensorDll.dll';
  function __GetWeight():PAnsiChar;stdcall;external 'SensorDll.dll';
  function __Tare(Id:PAnsiChar):Integer; stdcall;external 'SensorDll.dll';
  function __Zero(Id:PAnsiChar):Integer; stdcall;external 'SensorDll.dll';
  function __ReadTare(Id:PAnsiChar;var sTare:PAnsiChar):LongBool;stdcall;external 'SensorDll.dll';
  function __Taref(Value:Word;Id:PAnsiChar):Boolean;stdcall;external 'SensorDll.dll';


implementation

{$R *.dfm}

procedure DisplayIS1Info(status,sign,Weight,fUnit:PAnsiChar;flag:Integer);stdcall;
var
  fstatus,fweight,oweight : string;
begin
  //
  fstatus := PAnsiChar(status);
  if fstatus = 'F' then frmDemoMain.weightStatus.Caption := 'Weight overflow or Boot without zeroing';
  if fstatus = 'S' then frmDemoMain.weightStatus.Caption := 'Stable';
  if fstatus = 'U' then frmDemoMain.weightStatus.Caption := 'Unstable';

  oweight := PAnsiChar(Weight);
  fweight := PAnsiChar(sign);
  fweight := fweight + PAnsiChar(Weight);
  fweight := fweight + PAnsiChar(fUnit);
  frmDemoMain.strTareUnit:=PAnsiChar(fUnit);

  frmDemoMain.NeoNumLED.Caption := Trim(fweight);

  if fstatus = 'F' then
    frmDemoMain.NeoNumLED.Caption := '----------';

  if flag and $10 = $10 then frmDemoMain.zeroPan.Color := clGreen
  else frmDemoMain.zeroPan.Color := clBtnFace;

  if flag and $20 = $20 then
  begin
    frmDemoMain.flayPan.Color := clGreen;
    if (fstatus = 'U') and (StrToFloat(oweight)>0) then
      isCanTare := False
    else isCanTare := True;
  end
  else frmDemoMain.flayPan.Color := clBtnFace;
end;



procedure TfrmDemoMain.btn1Click(Sender: TObject);
begin
  if __Open(PAnsiChar(AnsiString(cbb1.Text)),StrToInt(cbb2.Text)) then
    mmo1.Lines.Add('Port open successfully')
  else
    mmo1.Lines.Add('Failed to open port');
end;

procedure TfrmDemoMain.FormCreate(Sender: TObject);
begin
  blnTare:=False;
//  ECRIDCaption:='123456';
  __Config(5,2000,True,nil,nil,
              nil,nil,@DisplayIS1Info,nil);
end;

procedure TfrmDemoMain.btn2Click(Sender: TObject);
begin
  if __Close then
    mmo1.Lines.Add('Close port successfully')
  else
    mmo1.Lines.Add('Failed to close port');
end;

procedure TfrmDemoMain.btndeTareClick(Sender: TObject);
begin
//  if isCanTare then
  __Tare(PAnsiChar('1234'));
end;

procedure TfrmDemoMain.btnClearClick(Sender: TObject);
begin
  __Zero(PAnsiChar('1234'));
end;

procedure TfrmDemoMain.Button1Click(Sender: TObject);
begin
  ShowMessage(__GetWeight());
end;

procedure TfrmDemoMain.Button6Click(Sender: TObject);
var
  s:PAnsiChar;
begin
  blnTare:=True;
  GetMem(s,200);
  if __ReadTare(PAnsiChar('1234'),s) then
  begin
    if PAnsiChar(s)<>'' then
      Edit1.Text:=s+strTareUnit;
    if s<>nil then
     s:=nil;
  end;
end;

procedure TfrmDemoMain.Button7Click(Sender: TObject);
var
  d:Word;
begin
  d:=Word(StrToInt(Edit2.Text));
  if __Taref(d,PAnsiChar('1234')) then
     mmo1.Lines.Add('Set beforehand  tare successfully')
  else
     mmo1.Lines.Add('Failed to set beforehand  tare');
end;

end.
