using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CodeRoadMap_WebForms.RoadMap.DemosFactory.Views
{
    public partial class VariablesYTiposDeDatos : System.Web.UI.Page
    {
        private int Experience = 5;
        protected string NameOwner = "Brayan Adair Montaño Zamora";
        protected void Page_Load(object sender, EventArgs e)
        {
            ShowOnLoad();
        }
        protected void ShowOnLoad()
        {
           PrimitiveVariables();
            ContsAndVariables();
            ControlStructures();
            ExceptionHandling();
        }
        protected void PrimitiveVariables()
        {
            int IntVariable = 10;
            string TextVariable = "Hello, World!";
            bool BoolVariable = true;
            double DoubleVariable = 20.5;
            char CharacterVariable = 'A';
            lblInt.Text = "Int Number: " + IntVariable.ToString();
            lblDouble.Text = "Double Number: " + DoubleVariable.ToString();
            lblString.Text = "Static Text " + TextVariable;
            lblBool.Text = "Boolean Val: " + BoolVariable.ToString();
            lblChar.Text = "Char Static " + CharacterVariable.ToString();
        }
        protected void ContsAndVariables()
        {
            const int DaysOfWeeks = 7;
            const string NamePortfolio = "Road Map in c# practice";
            lblDaysOfWeeks.Text = "Const Int: " + DaysOfWeeks.ToString();
            lblProjectName.Text = "Const String: " + NamePortfolio;
            lblExperience.Text = "experience Int: " + Experience.ToString();
            lblNameOwner.Text = "Name Owner: " + NameOwner;

        }
        protected void ControlStructures()
        {
            //CONDICIONAL IF ELSE
            int number = 10;
            if (number > 5)
            {
                lblIfConditional.Text = "The number is greater than 5";
            }
            else
            {
                lblIfConditional.Text = "The number is 5 or less";
            }
            //SWITCH CASE
            string day = "Thuesday";
            switch (day)
            {
                case "Monday":
                    lblSwitchCase.Text += "<br/>It's Monday, the start of the week!";
                    break;
                case "Tuesday":
                    lblSwitchCase.Text += "<br/>It's Tuesday, keep going!";
                    break;
                case "Friday":
                    lblSwitchCase.Text += "<br/>It's Friday, the weekend is near!";
                    break;
                default:
                    lblSwitchCase.Text += "<br/>It's just another day.";
                    break;
            }
            //BUCLE FOR
            lblForLoop.Text = "For Loop: ";
            for (int i = 1; i <= 5; i++)
            {
                lblForLoop.Text += i.ToString() + " ";
            }
            //BUCLE WHILE
            lblWhileLoop.Text = "<br/>While Loop: ";
            int count = 1;
            while (count <= 5)
            {
                lblWhileLoop.Text += count.ToString() + " ";
                count++;

            }
            //BUCLE DO WHILE
            lblDoWhileLoop.Text = "<br/>Do While Loop: ";
            int doCount = 1;
            do
            {
                lblDoWhileLoop.Text += doCount.ToString() + " ";
                doCount++;
            } while (doCount <= 5);
            //FOREACH
            lblForeachLoop.Text = "<br/>Foreach Loop: ";
            string[] fruits = { "Apple", "Banana", "Cherry" };
            foreach (string fruit in fruits)
            {
                lblForeachLoop.Text += fruit + " ";
            }
        }
        protected void ExceptionHandling()
        {
            lblExceptionHandling.Text = "<br/>Exception Handling: ";
            try
            {
                int zero = 0;
                int result = 10 / zero;
            }
            catch (DivideByZeroException ex)
            {
                lblExceptionHandling.Text += "Error: Division by zero is not allowed.";
            }
            catch (Exception ex)
            {
                lblExceptionHandling.Text += "An unexpected error occurred: " + ex.Message;
            }
            finally
            {
                lblExceptionHandling.Text += " End of exception handling.";
            }
        }
        //kadane's algorithm
        //O(n) time complexity
        //O(1) space complexity
        protected int MaxSubArray(int[] nums)
        {
            int maxSoFar = nums[0];
            int maxEndingHere = nums[0];
            for (int i = 1; i < nums.Length; i++)
            {
                maxEndingHere = Math.Max(nums[i], maxEndingHere + nums[i]);
                maxSoFar = Math.Max(maxSoFar, maxEndingHere);
            }
            return maxSoFar;
        }
        public static int MaxSubarraySum(int[] nums)
        {
            if (nums.Length == 0) 
                return 0;
            int maxSuma = nums[0];
            int sumaActual = nums[0]; 
            for (int i = 1; i < nums.Length; i++) 
            {
                sumaActual = Math.Max(nums[i], sumaActual + nums[i]);
                maxSuma = Math.Max(maxSuma, sumaActual);
            }
            return maxSuma; 
        }
        //
    }
}