using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Windows.Forms;
using System.IO;
using System.IO.Ports;
using System.Runtime.InteropServices;
using System.Threading;

namespace WindowsFormsApplication1
{
    
    public partial class Form1 : Form
    {
        DllClass.SensorInfo sendorinfo;
        DllClass.IS1Info is1Info;

        public Form1()
        {
            InitializeComponent();
        }

        private void btnOpen_Click(object sender, EventArgs e)
        {
          
            is1Info = DisplayIS1Info;
            DllClass.__SetCallBackFunc("IS1INFO", is1Info);

            string cname = comboBox1.Text;
            int brate = Convert.ToInt32(comboBox2.Text);
            bool ret = DllClass.__Open(cname, brate);
            if (ret)
            {
                log.Text = log.Text + "串口打开成功";
            }
            else
            {
                log.Text = log.Text + "串口打开失败";
            }
            
        }

        private void btnClose_Click(object sender, EventArgs e)
        {
            if (DllClass.__Close())
            {
                log.Text = log.Text + "串口关闭成功";
            }
            else
            {
                log.Text = log.Text + "串口关闭失败";
            }

        }

        private void btnGetWeight_Click(object sender, EventArgs e)
        {
            //string wgt = DllClass.__GetWeight();
            //log.Text = log.Text + wgt;

        }

        public void DisplayIS1Info(string status, string sign, string Weight, string fUnit, int flag)
        {
            string fstatus,fweight,oweight;
            fstatus = status;
            if (fstatus == "F")
            {
                label6.Text = "重量溢出或没有开机归零";
            }
            if (fstatus == "S")
            {
                label6.Text = "重量稳定";
            }
            if (fstatus == "U")
            {
                label6.Text= "重量不稳定";
            }

            oweight = Weight;
            fweight = sign;
            fweight = fweight + Weight;
            fweight = fweight + fUnit;

            label7.Text = fweight.Trim();

            if (fstatus == "F")
            {
                label7.Text = "---------------";
            }
        }

        private void button1_Click(object sender, EventArgs e)
        {

            
        }

        private void btnGetWeight_Click_1(object sender, EventArgs e)
        {

                StringBuilder sRet = new StringBuilder(256);
                bool bRet = DllClass.__GetWeightEx(sRet);
                log.Text = log.Text + "\r\n" + sRet.ToString();
        }

        private void button2_Click(object sender, EventArgs e)
        {
            DllClass.__SetCommMode(4);
            StringBuilder sdevs = new StringBuilder(4096);
            if (DllClass.__EnumUsbDeviceStr(ref sdevs)) {
                string[] lst = sdevs.ToString().Trim().Split('\n');
                cbxUSBPrn.Items.Clear();
                for (int i=0; i<lst.Length; i++)
                {
                    cbxUSBPrn.Items.Add(lst[i]);
                }
            }            
        }

        private void btnOpenUSB_Click(object sender, EventArgs e)
        {
 
            is1Info = DisplayIS1Info;
            DllClass.__SetCallBackFunc("IS1INFO", is1Info);

            string sdev = cbxUSBPrn.Text;
            DllClass.__SetCommMode(4);
            DllClass.__SetUsbDeviceStr(sdev);

            bool ret = DllClass.__Open("", 0);
            if (ret)
            {
                log.Text = log.Text + "USB打开成功";
                
            }
            else
            {
                log.Text = log.Text + "USB打开失败";
            }
  
        }

        private void btnCloseUSB_Click(object sender, EventArgs e)
        {
            DllClass.__SetCommMode(4);
            if (DllClass.__Close())
            {
                log.Text = log.Text + "USB关闭成功";
            }
            else
            {
                log.Text = log.Text + "USB关闭失败";
            }
        }

        private void Form1_Load(object sender, EventArgs e)
        {

        }

        private void button5_Click(object sender, EventArgs e)
        {
            IntPtr temp = DllClass.GetWeight();
            string sRet = Marshal.PtrToStringAnsi(temp);
            log.Text = log.Text + "\r\n" + sRet.ToString();
        }

        private void btn_Zero_Click(object sender, EventArgs e)
        {
           if (DllClass.__Zero("1234"))
            {
                log.Text = log.Text + "\r\n" + "Zero success";
            }
           else
            {
                log.Text = log.Text + "\r\n" + "Zero fail";
            }
        }

        private void btn_Tare_Click(object sender, EventArgs e)
        {
            if (DllClass.__Tare("1234"))
            {
                log.Text = log.Text + "\r\n" + "Tare success";
            }
            else
            {
                log.Text = log.Text + "\r\n" + "Tare fail";
            }
        }
    }


}
