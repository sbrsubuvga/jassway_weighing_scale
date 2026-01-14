namespace WindowsFormsApplication1
{
    partial class Form1
    {
        /// <summary>
        /// 必需的设计器变量。
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// 清理所有正在使用的资源。
        /// </summary>
        /// <param name="disposing">如果应释放托管资源，为 true；否则为 false。</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows 窗体设计器生成的代码

        /// <summary>
        /// 设计器支持所需的方法 - 不要
        /// 使用代码编辑器修改此方法的内容。
        /// </summary>
        private void InitializeComponent()
        {
            this.btnOpen = new System.Windows.Forms.Button();
            this.btnClose = new System.Windows.Forms.Button();
            this.comboBox1 = new System.Windows.Forms.ComboBox();
            this.comboBox2 = new System.Windows.Forms.ComboBox();
            this.label2 = new System.Windows.Forms.Label();
            this.label3 = new System.Windows.Forms.Label();
            this.btnGetWeight = new System.Windows.Forms.Button();
            this.log = new System.Windows.Forms.RichTextBox();
            this.label6 = new System.Windows.Forms.Label();
            this.label7 = new System.Windows.Forms.Label();
            this.button2 = new System.Windows.Forms.Button();
            this.cbxUSBPrn = new System.Windows.Forms.ComboBox();
            this.btnOpenUSB = new System.Windows.Forms.Button();
            this.btnCloseUSB = new System.Windows.Forms.Button();
            this.button5 = new System.Windows.Forms.Button();
            this.btn_Zero = new System.Windows.Forms.Button();
            this.btn_Tare = new System.Windows.Forms.Button();
            this.SuspendLayout();
            // 
            // btnOpen
            // 
            this.btnOpen.Location = new System.Drawing.Point(268, 66);
            this.btnOpen.Name = "btnOpen";
            this.btnOpen.Size = new System.Drawing.Size(75, 23);
            this.btnOpen.TabIndex = 0;
            this.btnOpen.Text = "Open";
            this.btnOpen.UseVisualStyleBackColor = true;
            this.btnOpen.Click += new System.EventHandler(this.btnOpen_Click);
            // 
            // btnClose
            // 
            this.btnClose.Location = new System.Drawing.Point(268, 95);
            this.btnClose.Name = "btnClose";
            this.btnClose.Size = new System.Drawing.Size(75, 23);
            this.btnClose.TabIndex = 1;
            this.btnClose.Text = "Close";
            this.btnClose.UseVisualStyleBackColor = true;
            this.btnClose.Click += new System.EventHandler(this.btnClose_Click);
            // 
            // comboBox1
            // 
            this.comboBox1.FormattingEnabled = true;
            this.comboBox1.Items.AddRange(new object[] {
            "COM1",
            "COM2",
            "COM3",
            "COM4"});
            this.comboBox1.Location = new System.Drawing.Point(123, 65);
            this.comboBox1.Name = "comboBox1";
            this.comboBox1.Size = new System.Drawing.Size(121, 20);
            this.comboBox1.TabIndex = 2;
            this.comboBox1.Text = "COM4";
            // 
            // comboBox2
            // 
            this.comboBox2.FormattingEnabled = true;
            this.comboBox2.Items.AddRange(new object[] {
            "9600"});
            this.comboBox2.Location = new System.Drawing.Point(123, 91);
            this.comboBox2.Name = "comboBox2";
            this.comboBox2.Size = new System.Drawing.Size(121, 20);
            this.comboBox2.TabIndex = 3;
            this.comboBox2.Text = "9600";
            // 
            // label2
            // 
            this.label2.AutoSize = true;
            this.label2.Location = new System.Drawing.Point(27, 71);
            this.label2.Name = "label2";
            this.label2.Size = new System.Drawing.Size(71, 12);
            this.label2.TabIndex = 5;
            this.label2.Text = "Serial Port";
            // 
            // label3
            // 
            this.label3.AutoSize = true;
            this.label3.Location = new System.Drawing.Point(39, 99);
            this.label3.Name = "label3";
            this.label3.Size = new System.Drawing.Size(59, 12);
            this.label3.TabIndex = 6;
            this.label3.Text = "Baud rate";
            // 
            // btnGetWeight
            // 
            this.btnGetWeight.Location = new System.Drawing.Point(574, 135);
            this.btnGetWeight.Name = "btnGetWeight";
            this.btnGetWeight.Size = new System.Drawing.Size(80, 23);
            this.btnGetWeight.TabIndex = 7;
            this.btnGetWeight.Text = "GetWeightEx";
            this.btnGetWeight.UseVisualStyleBackColor = true;
            this.btnGetWeight.Click += new System.EventHandler(this.btnGetWeight_Click_1);
            // 
            // log
            // 
            this.log.Location = new System.Drawing.Point(410, 178);
            this.log.Name = "log";
            this.log.Size = new System.Drawing.Size(281, 251);
            this.log.TabIndex = 8;
            this.log.Text = "";
            // 
            // label6
            // 
            this.label6.AutoSize = true;
            this.label6.Location = new System.Drawing.Point(170, 178);
            this.label6.Name = "label6";
            this.label6.Size = new System.Drawing.Size(41, 12);
            this.label6.TabIndex = 23;
            this.label6.Text = "label6";
            // 
            // label7
            // 
            this.label7.AutoSize = true;
            this.label7.Location = new System.Drawing.Point(39, 178);
            this.label7.Name = "label7";
            this.label7.Size = new System.Drawing.Size(41, 12);
            this.label7.TabIndex = 24;
            this.label7.Text = "label7";
            // 
            // button2
            // 
            this.button2.Location = new System.Drawing.Point(24, 12);
            this.button2.Name = "button2";
            this.button2.Size = new System.Drawing.Size(128, 23);
            this.button2.TabIndex = 28;
            this.button2.Text = "Enum USB";
            this.button2.UseVisualStyleBackColor = true;
            this.button2.Click += new System.EventHandler(this.button2_Click);
            // 
            // cbxUSBPrn
            // 
            this.cbxUSBPrn.FormattingEnabled = true;
            this.cbxUSBPrn.Location = new System.Drawing.Point(158, 14);
            this.cbxUSBPrn.Name = "cbxUSBPrn";
            this.cbxUSBPrn.Size = new System.Drawing.Size(336, 20);
            this.cbxUSBPrn.TabIndex = 29;
            // 
            // btnOpenUSB
            // 
            this.btnOpenUSB.Location = new System.Drawing.Point(517, 11);
            this.btnOpenUSB.Name = "btnOpenUSB";
            this.btnOpenUSB.Size = new System.Drawing.Size(75, 23);
            this.btnOpenUSB.TabIndex = 30;
            this.btnOpenUSB.Text = "Open USB";
            this.btnOpenUSB.UseVisualStyleBackColor = true;
            this.btnOpenUSB.Click += new System.EventHandler(this.btnOpenUSB_Click);
            // 
            // btnCloseUSB
            // 
            this.btnCloseUSB.Location = new System.Drawing.Point(598, 11);
            this.btnCloseUSB.Name = "btnCloseUSB";
            this.btnCloseUSB.Size = new System.Drawing.Size(75, 23);
            this.btnCloseUSB.TabIndex = 31;
            this.btnCloseUSB.Text = "Close USB";
            this.btnCloseUSB.UseVisualStyleBackColor = true;
            this.btnCloseUSB.Click += new System.EventHandler(this.btnCloseUSB_Click);
            // 
            // button5
            // 
            this.button5.Location = new System.Drawing.Point(493, 135);
            this.button5.Name = "button5";
            this.button5.Size = new System.Drawing.Size(75, 23);
            this.button5.TabIndex = 36;
            this.button5.Text = "GetWeight";
            this.button5.UseVisualStyleBackColor = true;
            this.button5.Click += new System.EventHandler(this.button5_Click);
            // 
            // btn_Zero
            // 
            this.btn_Zero.Location = new System.Drawing.Point(29, 135);
            this.btn_Zero.Name = "btn_Zero";
            this.btn_Zero.Size = new System.Drawing.Size(75, 23);
            this.btn_Zero.TabIndex = 37;
            this.btn_Zero.Text = "Zero";
            this.btn_Zero.UseVisualStyleBackColor = true;
            this.btn_Zero.Click += new System.EventHandler(this.btn_Zero_Click);
            // 
            // btn_Tare
            // 
            this.btn_Tare.Location = new System.Drawing.Point(136, 135);
            this.btn_Tare.Name = "btn_Tare";
            this.btn_Tare.Size = new System.Drawing.Size(75, 23);
            this.btn_Tare.TabIndex = 38;
            this.btn_Tare.Text = "Tare";
            this.btn_Tare.UseVisualStyleBackColor = true;
            this.btn_Tare.Click += new System.EventHandler(this.btn_Tare_Click);
            // 
            // Form1
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 12F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(703, 441);
            this.Controls.Add(this.btn_Tare);
            this.Controls.Add(this.btn_Zero);
            this.Controls.Add(this.button5);
            this.Controls.Add(this.btnCloseUSB);
            this.Controls.Add(this.btnOpenUSB);
            this.Controls.Add(this.cbxUSBPrn);
            this.Controls.Add(this.button2);
            this.Controls.Add(this.label7);
            this.Controls.Add(this.label6);
            this.Controls.Add(this.log);
            this.Controls.Add(this.btnGetWeight);
            this.Controls.Add(this.label3);
            this.Controls.Add(this.label2);
            this.Controls.Add(this.comboBox2);
            this.Controls.Add(this.comboBox1);
            this.Controls.Add(this.btnClose);
            this.Controls.Add(this.btnOpen);
            this.Name = "Form1";
            this.Text = "Form1";
            this.Load += new System.EventHandler(this.Form1_Load);
            this.ResumeLayout(false);
            this.PerformLayout();

        }

        #endregion

        private System.Windows.Forms.Button btnOpen;
        private System.Windows.Forms.Button btnClose;
        private System.Windows.Forms.ComboBox comboBox1;
        private System.Windows.Forms.ComboBox comboBox2;
        private System.Windows.Forms.Label label2;
        private System.Windows.Forms.Label label3;
        private System.Windows.Forms.Button btnGetWeight;
        private System.Windows.Forms.RichTextBox log;
        private System.Windows.Forms.Label label6;
        private System.Windows.Forms.Label label7;
        private System.Windows.Forms.Button button2;
        private System.Windows.Forms.ComboBox cbxUSBPrn;
        private System.Windows.Forms.Button btnOpenUSB;
        private System.Windows.Forms.Button btnCloseUSB;
        private System.Windows.Forms.Button button5;
        private System.Windows.Forms.Button btn_Zero;
        private System.Windows.Forms.Button btn_Tare;
    }
}

