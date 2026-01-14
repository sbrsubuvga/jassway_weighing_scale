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
         ErrorInfo,RecInfo,opboxInfo,leadinfo,IS1Info,PotInfo:Pointer;PSXFlag:Boolean=False);stdcall;external 'SensorDll.dll';
  function __Open(CommName:PChar;BaudRate:Integer):Boolean;stdcall;external 'SensorDll.dll';
  function __Close:Boolean;stdcall;external 'SensorDll.dll';
  function __GetWeight():PChar;stdcall;external 'SensorDll.dll';
  function __Tare(Id:PChar):Integer; stdcall;external 'SensorDll.dll';
  function __Zero(Id:PChar):Integer; stdcall;external 'SensorDll.dll';
  function __Weight(Id:PChar):LongBool;stdcall;external 'SensorDll.dll';
  function __ReadTare(Id:PChar;sTare:PChar):LongBool;stdcall;external 'SensorDll.dll';
  function __Taref(Value:Word;Id:PChar):Boolean;stdcall;external 'SensorDll.dll';


implementation

{$R *.dfm}

procedure DisplayIS1Info(status,sign,Weight,fUnit:PChar;flag:Integer);stdcall;
var
  fstatus,fweight,oweight : string;
begin
  //
  fstatus := PChar(status);
  if fstatus = 'F' then frmDemoMain.weightStatus.Caption := '重量溢出或没有开机归零';
  if fstatus = 'S' then frmDemoMain.weightStatus.Caption := '重量稳定';
  if fstatus = 'U' then frmDemoMain.weightStatus.Caption := '重量不稳定';

  oweight := PChar(Weight);
  fweight := PChar(sign);
  fweight := fweight + PChar(Weight);
  fweight := fweight + PChar(fUnit);
  frmDemoMain.strTareUnit:=PChar(fUnit);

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
  if __Open(PChar(cbb1.Text),StrToInt(cbb2.Text)) then
    mmo1.Lines.Add('串口打开成功')
  else
    mmo1.Lines.Add('串口打开失败');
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
    mmo1.Lines.Add('串口关闭成功')
  else
    mmo1.Lines.Add('串口关闭失败');
end;

procedure TfrmDemoMain.btndeTareClick(Sender: TObject);
begin
  __Tare(PChar('1234'));
end;

procedure TfrmDemoMain.btnClearClick(Sender: TObject);
begin
   __Zero(PChar('1234'))
end;

procedure TfrmDemoMain.Button1Click(Sender: TObject);
begin
  ShowMessage(__GetWeight());
end;

procedure TfrmDemoMain.Button6Click(Sender: TObject);
var
  s:pchar;
begin
  blnTare:=True;
  GetMem(s,100);
  try
  if __ReadTare(PChar('1234'),s) then
  begin
    if pchar(s)<>'' then
      Edit1.Text:=s+strTareUnit;
  end;
  finally
    FreeMem(s);
  end;
end;

procedure TfrmDemoMain.Button7Click(Sender: TObject);
var
  d:Word;
begin
  d:=Word(StrToInt(Edit2.Text));
  if __Taref(d,PChar('1234')) then
     mmo1.Lines.Add('预制去皮成功')
  else
     mmo1.Lines.Add('预制去皮失败');
end;

end.
