
using EmployeeMangmentSystem;
using System;
using System.Collections.Generic;
using System.Linq;

namespace EmployeeMangmentSystem
{
    public partial class Salary : System.Web.UI.Page
    {
        public Salary salary { get; set; }
        
            public int Id { get; set; }
            public string EmployeeName { get; set; }
            public double BasicSalary { get; set; }
            public double Bonus { get; set; }
            public double Deduction { get; set; }
            public double NetSalary { get; set; }
        public static List<Salary> salList = new List<Salary>();
        //static List<Salary> salList = new List<Salary>();

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 Login check
            if (Session["user"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            double basic = Convert.ToDouble(txtBasic.Text);
            double bonus = Convert.ToDouble(txtBonus.Text);
            double deduction = Convert.ToDouble(txtDeduction.Text);

            double net = basic + bonus - deduction;

            if (hdnId.Value == "")
            {
                // ADD
                Salary sal = new Salary()
                {
                    Id = salList.Count + 1,
                    EmployeeName = txtEmpName.Text,
                    BasicSalary = basic,
                    Bonus = bonus,
                    Deduction = deduction,
                    NetSalary = net
                };

                salList.Add(sal);
            }
            else
            {
                // UPDATE
                int id = Convert.ToInt32(hdnId.Value);
                Salary sal = salList.FirstOrDefault(x => x.Id == id);

                if (sal != null)
                {
                    sal.EmployeeName = txtEmpName.Text;
                    sal.BasicSalary = basic;
                    sal.Bonus = bonus;
                    sal.Deduction = deduction;
                    sal.NetSalary = net;
                }

                hdnId.Value = "";
            }

            ClearFields();
            BindGrid();
        }

        protected void gvSalary_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditSal")
            {
                Salary sal = salList.FirstOrDefault(x => x.Id == id);

                if (sal != null)
                {
                    txtEmpName.Text = sal.EmployeeName;
                    txtBasic.Text = sal.BasicSalary.ToString();
                    txtBonus.Text = sal.Bonus.ToString();
                    txtDeduction.Text = sal.Deduction.ToString();
                    hdnId.Value = sal.Id.ToString();
                }
            }

            if (e.CommandName == "DeleteSal")
            {
                salList.RemoveAll(x => x.Id == id);
                BindGrid();
            }
        }

        private void BindGrid()
        {
            gvSalary.DataSource = salList;
            gvSalary.DataBind();
        }

        private void ClearFields()
        {
            txtEmpName.Text = "";
            txtBasic.Text = "";
            txtBonus.Text = "";
            txtDeduction.Text = "";
        }
        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Dashboard.aspx");
        }
    }
}