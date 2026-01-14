package com.aclas.dll;

import java.awt.ComponentOrientation;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

import javax.swing.JButton;
import javax.swing.JComboBox;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JTextArea;

import com.sun.jna.Native;
import com.sun.jna.win32.StdCallLibrary;


public class Main {

	public interface DLLMain extends StdCallLibrary {
		interface SENSORINFOCallback extends StdCallCallback {
			void SENSORINFO(double NetWeight, double Tare, double Grossweight, int Mode, int DecimalDigit, int UnitChar,
		            int OldAd, int FilterAd, int ZeroAd, int WeightAd, int flag);
			
		}
		
		interface IS1INFOCallback extends StdCallCallback {
			void IS1Info(String status, String sign, String Weight,
					String fUnit, int flag);
		}
		
		public void __SetCallBackFunc(String funcId, StdCallCallback IS1Info);

		public boolean __Open(String comname, int Bate);
		public boolean __Close();
		public String __GetWeight();

		public boolean __Zero(String ID);
		public boolean __Tare(String ID);
		public void __DoEvents();
		
	}

	static DLLMain MainDll = (DLLMain) Native.loadLibrary("SensorDll",DLLMain.class);
	
	static JLabel lblSetmode = new JLabel("USB Device:");
	static JComboBox cbxUSBStr = new JComboBox();
	static JButton btnUSBOpen = new JButton("USB Open");
	static JButton btnUSBClose = new JButton("USB Close");
	static JButton btnUSBStr = new JButton("EnumUsbDevice");
	
	static JLabel lblCom = new JLabel("串口名称：");
	static JComboBox cbxCOMStr = new JComboBox();
	

	static JLabel lblInfo = new JLabel("-----------");
	static JButton btnOpen = new JButton("打开串口");
	static JButton btnClose = new JButton("关闭串口");
	
	static JButton btnGetWeight = new JButton("GetWeight");
	static JButton btnZero = new JButton("Zero");
	static JButton btnTare = new JButton("Tare");
	static JTextArea Text = new JTextArea("Text");
	
	////
	
	static JLabel lbl1 = new JLabel("净重：");
	static JLabel lbl2 = new JLabel("皮重：");
	static JLabel lbl3 = new JLabel("毛重：");
	
	
	static JLabel lblWight = new JLabel("0.000  ");
	static JLabel lblTare = new JLabel("0.000  ");
	static JLabel lblGrossweight = new JLabel("0.000  ");	
	
	
	static JLabel lblStatus1 = new JLabel("Status1");
	static JLabel lblStatus2 = new JLabel("Status2");
	static JLabel lblStatus3 = new JLabel("Status3");
	static JLabel lblStatus4 = new JLabel("Status4");
	static JLabel lblStatus5 = new JLabel("Status5");
	static JLabel lblStatus6 = new JLabel("Status6");
	static JLabel lblStatus7 = new JLabel("Status7");

	static JFrame frame = new JFrame("DLL java demo 程序");

	
	
	static DLLMain.IS1INFOCallback IS1INFO = new DLLMain.IS1INFOCallback(){
		
		public void IS1Info(String status, String sign, String Weight,
				String fUnit, int flag) {
			// TODO Auto-generated method stub
			lblInfo.setText(status + "," + sign + "," + Weight + "," + fUnit
					+ "," + flag + "," + "\r\n");
		}
	};

	static DLLMain.SENSORINFOCallback SENSORINFO = new DLLMain.SENSORINFOCallback() {

		String [] WeithUnit = {"公克","公斤","公吨","分(香港)","钱(香港)","两(香港)","斤(香港)",
	            "担(香港)","分(台湾)","钱(台湾)","两(台湾)","斤(台湾)","担(台湾)","盎司","磅","千磅"};
	  
	    public void SENSORINFO(double NetWeight, double Tare, double Grossweight, int Mode, int DecimalDigit, int UnitChar,
	            int OldAd, int FilterAd, int ZeroAd, int WeightAd, int flag){
	   	
	    	int flagMode = 0;
	        String unitval = WeithUnit[UnitChar];
	        
	 
	            if ((flag & 0x01) != 0x01)
	            {
	                //重量不稳定
	                lblStatus1.setText("重量不稳定");
	            }
	            else
	            {
	                //重量稳定
	            	lblStatus1.setText ( "重量稳定");
	            }

	            if ((flag & 0x02) == 0x02)
	            {
	                flagMode = 0xFF;
	                //重量溢出
	                lblStatus2.setText ( "重量溢出");
	            }
	            else
	            {
	                //重量正常
	            	lblStatus2.setText ( "重量正常");
	            }

	            if ((flag & 0x04) == 0x04)
	            {
	                //没有开机归零
	            	lblStatus3.setText ( "没有开机归零");
	            }
	            else
	            {
	                //开机归零
	            	lblStatus3.setText (  "开机归零");
	            }

	            if ((flag & 0x08) == 0x08)
	            {
	                //当前重量小于最小称量范围
	            	lblStatus4.setText ( "当前重量小于最小称量范围");
	            }
	            else
	            {
	                //当前重量大于最小称量范围
	            	lblStatus4.setText ( "当前重量大于最小称量范围");
	            }

	            if ((flag & 0x10) == 0x10)
	            {
	                //当前OP盒被软解锁
	            	lblStatus5.setText (  "当前OP盒被软解锁");
	            }
	            else
	            {
	                //当前OP盒没有软解锁
	            	lblStatus5.setText ( "当前OP盒没有软解锁");
	            }

	            if ((flag & 0x20) == 0x20)
	            {
	                //当前OP盒硬件解锁
	            	lblStatus6.setText ( "当前OP盒硬件解锁");
	            }
	            else
	            {
	                //当前OP盒硬件没解锁
	            	lblStatus6.setText ( "当前OP盒硬件没解锁");
	            }

	            if ((flag & 0x40) == 0x40)
	            {
	                //结果的最低位永远为零
	            	lblStatus7.setText (  "结果的最低位永远为零");
	            }
	            else
	            {
	                //结果的最低位可能非零
	            	lblStatus7.setText ( "结果的最低位可能非零");
	            }
	            
	            switch (Mode)
	            {
	                case 0:
	                    {
	                        lblWight.setText(NetWeight + unitval);
	                        lblTare.setText( "0.00" + unitval);
	                        lblGrossweight.setText("0.00" + unitval);
	                        break;
	                    }
	                case 1:
	                case 2:
	                    {

	                    	lblWight.setText( NetWeight +  unitval);
	                    	lblTare.setText( Tare + unitval);
	                    	lblGrossweight.setText( Grossweight + unitval);
	                        if (Mode == 2)
	                        {
	                        	lbl2.setText("预制皮重:");
	                        }
	                        else
	                        {
	                        	lbl2.setText("皮重:");
	                        }
	                        break;
	                    }
	            }

	        if (flagMode == 0xFF)
	        {
	        	lblWight.setText("-----");
	        	lblTare.setText( "-----");
	        	lblGrossweight.setText("-----");

	        }
	    }
	};
	
	
	

	public static void main(String[] args) {

		
		MainDll.__SetCallBackFunc("SENSORINFO",SENSORINFO);
		MainDll.__SetCallBackFunc("IS1INFO",IS1INFO);
		
		frame.setDefaultCloseOperation(3);
		frame.setSize(720, 550);
		frame.setLocation(200, 200);
		frame.setLayout(null);
		frame.setVisible(true);
		frame.setTitle("DLL Java DEMO!");
		
/*		 // 未测试
 * 		lblSetmode.setLocation(50, 30);
		lblSetmode.setSize(100, 20);
		frame.add(lblSetmode);
		
		cbxUSBStr.setLocation(125, 30);
		cbxUSBStr.setSize(360, 20);
		frame.add(cbxUSBStr);
		
		btnUSBStr.setLocation(500, 30);
		btnUSBStr.setSize(150, 20);
		frame.add(btnUSBStr);
		
		btnUSBOpen.setLocation(440, 60);
		btnUSBOpen.setSize(100, 30);
		frame.add(btnUSBOpen);

		btnUSBClose.setLocation(550, 60);
		btnUSBClose.setSize(100, 30);
		frame.add(btnUSBClose);
		*/
		lblCom.setLocation(150, 140);
		lblCom.setSize(100, 20);
		frame.add(lblCom);
		
		cbxCOMStr.setLocation(220, 140);
		cbxCOMStr.setSize(120, 20);
		cbxCOMStr.addItem("COM1");
		cbxCOMStr.addItem("COM2");
		cbxCOMStr.addItem("COM3");
		cbxCOMStr.addItem("COM4");
		cbxCOMStr.addItem("COM5");
		cbxCOMStr.addItem("COM6");
		cbxCOMStr.addItem("COM7");
		cbxCOMStr.addItem("COM8");
		cbxCOMStr.addItem("COM9");
		cbxCOMStr.addItem("COM10");
		cbxCOMStr.addItem("COM11");
		frame.add(cbxCOMStr);	
		
		
		btnOpen.setLocation(350, 130);
		btnOpen.setSize(100, 35);
		frame.add(btnOpen);

		btnClose.setLocation(460, 130);
		btnClose.setSize(100, 35);
		frame.add(btnClose);		
		
		btnZero.setLocation(50, 300);
		btnZero.setSize(150, 50);
		frame.add(btnZero);

		btnTare.setLocation(250, 300);
		btnTare.setSize(150, 50);
		frame.add(btnTare);
		
		btnGetWeight.setLocation(250, 200);
		btnGetWeight.setSize(150, 50);
		frame.add(btnGetWeight);

		Text.setLocation(410, 200);
		Text.setSize(240, 150);
		Text.setText("");
		frame.add(Text);

		lblInfo.setFont(new java.awt.Font("宋体", 0, 20));
		lblInfo.setLocation(50, 200);
		lblInfo.setSize(240, 50);
		frame.add(lblInfo);
		
		
		////
		
		lbl1.setFont(new java.awt.Font("宋体", 0, 30));
		lbl1.setLocation(50, 355);
		lbl1.setSize(240, 40);
		frame.add(lbl1);
		
		lbl2.setFont(new java.awt.Font("宋体", 0, 30));
		lbl2.setLocation(50,395);
		lbl2.setSize(240, 40);
		frame.add(lbl2);
		
		lbl3.setFont(new java.awt.Font("宋体", 0, 30));
		lbl3.setLocation(50, 435);
		lbl3.setSize(240, 40);
		frame.add(lbl3);
		
		
		lblWight.setFont(new java.awt.Font("宋体", 0, 30));
		lblWight.setLocation(250, 355);
		lblWight.setSize(240, 40);
		frame.add(lblWight);
		
		lblTare.setFont(new java.awt.Font("宋体", 0, 30));
		lblTare.setLocation(250,395);
		lblTare.setSize(240, 40);
		frame.add(lblTare);
		
		lblGrossweight.setFont(new java.awt.Font("宋体", 0, 30));
		lblGrossweight.setLocation(250, 435);
		lblGrossweight.setSize(240, 40);
		frame.add(lblGrossweight);
		
		lblStatus1.setLocation(500, 355);
		lblStatus1.setSize(240, 20);
		frame.add(lblStatus1);
		
		lblStatus2.setLocation(500, 375);
		lblStatus2.setSize(240, 20);
		frame.add(lblStatus2);
		
		lblStatus3.setLocation(500, 395);
		lblStatus3.setSize(240, 20);
		frame.add(lblStatus3);
		
		lblStatus4.setLocation(500, 415);
		lblStatus4.setSize(240, 20);
		frame.add(lblStatus4);
		
		lblStatus5.setLocation(500, 435);
		lblStatus5.setSize(240, 20);
		frame.add(lblStatus5);
		
		lblStatus6.setLocation(500, 455);
		lblStatus6.setSize(240, 20);
		frame.add(lblStatus6);
		
		lblStatus7.setLocation(500, 475);
		lblStatus7.setSize(240, 20);
		frame.add(lblStatus7);
		
		
		///
		

		
		btnOpen.addActionListener(new ActionListener() {
			@Override
			public void actionPerformed(ActionEvent e) {
				// TODO Auto-generated method stub
				if (MainDll.__Open(cbxCOMStr.getSelectedItem().toString(), 9600))
					Text.append("Open OK!\r\n");
				else
					Text.append("Open Fail!\r\n");
			}
		});

		btnClose.addActionListener(new ActionListener() {
			@Override
			public void actionPerformed(ActionEvent e) {
				// TODO Auto-generated method stub
				MainDll.__Close();
				Text.append("Close!\r\n");
			}
		});

		btnGetWeight.addActionListener(new ActionListener() {
			@Override
			public synchronized void actionPerformed(ActionEvent e) {
				// TODO Auto-generated method stub
				if (Text.getLineCount() > 8) Text.setText(null);
				String s = MainDll.__GetWeight();
				Text.append(s + "!\r\n");
				
			}
		});
		
		
		btnTare.addActionListener(new ActionListener() {
			@Override
			public synchronized void actionPerformed(ActionEvent e) {
				// TODO Auto-generated method stub
				if(MainDll.__Tare("1234"))
					Text.append("Tare OK!\r\n");
				else
					Text.append("Tare Fail!\r\n");
			}
		});
		
		
		btnZero.addActionListener(new ActionListener() {
			@Override
			public synchronized void actionPerformed(ActionEvent e) {
				// TODO Auto-generated method stub
			if( MainDll.__Zero("1234"))
				Text.append("Zero OK!\r\n");
			else
				Text.append("Zero Fail!\r\n");
		
			}
		});
		while (true){
			MainDll.__DoEvents();
		}

	}
}
