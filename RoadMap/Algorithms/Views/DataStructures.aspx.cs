using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CodeRoadMap_WebForms.RoadMap.DemosFactory.Views
{
    public partial class DataStructures : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ShowDataStructures();
        }
        // Arrays
        protected void Arrays()
        {
            string[] fruits = { "Apple", "Banana", "Cherry" };
            lblArrays.Text = "Fruits: " + string.Join(", ", fruits);
        }
        // Lists
        protected void Lists()
        {
            List<string> colors = new List<string> { "Red", "Green", "Blue" };
            lblLists.Text = "Colors: " + string.Join(", ", colors);
        }
        // Dictionaries
        protected void Dictionaries()
        {
            Dictionary<int, string> days = new Dictionary<int, string>
            {
                { 1, "Monday" },
                { 2, "Tuesday" },
                { 3, "Wednesday" }
            };
            lblDictionaries.Text = "Days: " + string.Join(", ", days.Select(d => $"{d.Key}: {d.Value}"));
        }
        //queues
        protected void Queues()
        {
            Queue<string> queue = new Queue<string>();
            queue.Enqueue("First");
            queue.Enqueue("Second");
            queue.Enqueue("Third");
            lblQueues.Text = "Queue: " + string.Join(", ", queue);
        }
        //Stacks
        protected void Stacks()
        {
            Stack<string> stack = new Stack<string>();
            stack.Push("Bottom");
            stack.Push("Middle");
            stack.Push("Top");
            lblStacks.Text = "Stack: " + string.Join(", ", stack);
        }
        //trees
        protected void Trees()
        {
            // Simple representation of a tree using nested lists
            var tree = new List<object>
            {
                "Root",
                new List<object>
                {
                    "Child 1",
                    new List<object> { "Grandchild 1.1", "Grandchild 1.2" }
                },
                new List<object>
                {
                    "Child 2",
                    new List<object> { "Grandchild 2.1", "Grandchild 2.2" }
                }
            };
            lblTrees.Text = "Tree: " + string.Join(", ", tree.Select(t => t is List<object> ? "[" + string.Join(", ", (List<object>)t) + "]" : t.ToString()));
        }
        //linked lists
        protected void LinkedLists()
        {
            LinkedList<string> linkedList = new LinkedList<string>();
            linkedList.AddLast("Node 1");
            linkedList.AddLast("Node 2");
            linkedList.AddLast("Node 3");
            lblLinkedLists.Text = "Linked List: " + string.Join(", ", linkedList);
        }
        //hash sets
        protected void HashSets()
        {
            HashSet<string> hashSet = new HashSet<string> { "A", "B", "C", "A" }; // 'A' is duplicate
            lblHashSets.Text = "Hash Set: " + string.Join(", ", hashSet);
        }
        //graphs
        protected void Graphs()
        {
            // Simple representation of a graph using adjacency list
            var graph = new Dictionary<string, List<string>>
            {
                { "A", new List<string> { "B", "C" } },
                { "B", new List<string> { "A", "D" } },
                { "C", new List<string> { "A", "D" } },
                { "D", new List<string> { "B", "C" } }
            };
            lblGraphs.Text = "Graph: " + string.Join(", ", graph.Select(g => $"{g.Key}: [{string.Join(", ", g.Value)}]"));
        }
        //sets
        protected void Sets()
        {
            var set = new HashSet<int> { 1, 2, 3, 4, 5 };
            lblSets.Text = "Set: " + string.Join(", ", set);
        }
        protected void ShowDataStructures()
        {
            Arrays();
            Lists();
            Dictionaries();
            Queues();
            Stacks();
            Trees();
            LinkedLists();
            HashSets();
            Graphs();
            Sets();
        }

    }
}