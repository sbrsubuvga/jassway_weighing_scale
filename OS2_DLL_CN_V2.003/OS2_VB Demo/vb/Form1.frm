VERSION 5.00
Begin VB.Form Form1 
   Caption         =   "Form1"
   ClientHeight    =   5820
   ClientLeft      =   120
   ClientTop       =   450
   ClientWidth     =   10230
   LinkTopic       =   "Form1"
   ScaleHeight     =   5820
   ScaleWidth      =   10230
   StartUpPosition =   3  '窗口缺省
   Begin VB.CommandButton Command5 
      Caption         =   "归零"
      Height          =   375
      Left            =   3600
      TabIndex        =   6
      Top             =   3600
      Width           =   2655
   End
   Begin VB.CommandButton Command4 
      Caption         =   "去皮"
      Height          =   495
      Left            =   3600
      TabIndex        =   5
      Top             =   2880
      Width           =   2415
   End
   Begin VB.ComboBox Combo1 
      Height          =   300
      Left            =   960
      TabIndex        =   4
      Text            =   "COM1"
      Top             =   1320
      Width           =   3375
   End
   Begin VB.CommandButton Command3 
      Caption         =   "GetWeightEX"
      Height          =   495
      Left            =   3480
      TabIndex        =   3
      Top             =   2040
      Width           =   2535
   End
   Begin VB.CommandButton Command2 
      Caption         =   "GetWeight"
      Height          =   375
      Left            =   960
      TabIndex        =   1
      Top             =   3360
      Width           =   2055
   End
   Begin VB.CommandButton Command1 
      Caption         =   "OPEN"
      Height          =   375
      Left            =   960
      TabIndex        =   0
      Top             =   2520
      Width           =   2055
   End
   Begin VB.Label Label1 
      Caption         =   "Label1"
      Height          =   615
      Left            =   1320
      TabIndex        =   2
      Top             =   4200
      Width           =   2175
   End
End
Attribute VB_Name = "Form1"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Private Declare Function GetWeight Lib "SensorDll.dll" () As String
Private Declare Function udeTare Lib "SensorDll.dll" () As Integer
Private Declare Function uCleart Lib "SensorDll.dll" () As Integer
Private Declare Function GetWeightEx Lib "SensorDll.dll" (ByVal Weight As String) As Boolean


Private Declare Function OpenDevice Lib "SensorDll.dll" (ByVal commname As String, ByVal BaudRate As Integer) As Boolean
Private Sub Command1_Click()
        Dim nresult As Boolean
        Dim commname As String
        Dim BaudRate As Integer
        commname = Combo1.Text
        BaudRate = 9600
        nresult = OpenDevice(commname, BaudRate)
        If nresult Then
        MsgBox ("打开串口成功")
        Else
        MsgBox ("打开串口失败")
        End If
        
End Sub



Private Sub Command2_Click()
     Dim Weight As String
     Weight = GetWeight
     MsgBox (Weight)
     Label1.Caption = Weight
End Sub

Private Sub Command3_Click()
     Dim Weight As String
     Weight = Space(200)
     GetWeightEx (Weight)
     MsgBox (Weight)
     Label1.Caption = Weight
End Sub

Private Sub Command4_Click()
   Dim result As Integer
   result = udeTare
   If result Then
   MsgBox ("去皮成功")
   Else
   MsgBox ("去皮失败")
   End If
End Sub

Private Sub Command5_Click()
   Dim result As Integer
   result = uCleart
   If result Then
   MsgBox ("归零成功")
   Else
   MsgBox ("归零失败")
   End If
End Sub
