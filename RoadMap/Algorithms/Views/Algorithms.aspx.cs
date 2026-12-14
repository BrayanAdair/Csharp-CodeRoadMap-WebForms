using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CodeRoadMap_WebForms.RoadMap.Algorithms.Views
{
    public partial class Algorithms : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AllAlgorithms();
        }
        #region AUXILIARY CLASSES

        // Tree Node para algoritmos de árboles
        public class TreeNode
        {
            public int data;
            public TreeNode left, right;
            public TreeNode(int item)
            {
                data = item;
                left = right = null;
            }
        }

        // List Node para linked lists
        public class ListNode
        {
            public int val;
            public ListNode next;
            public ListNode(int x) { val = x; next = null; }
        }

        // Graph Node
        public class Node
        {
            public int val;
            public List<Node> neighbors;
            public Node() { val = 0; neighbors = new List<Node>(); }
            public Node(int _val) { val = _val; neighbors = new List<Node>(); }
            public Node(int _val, List<Node> _neighbors) { val = _val; neighbors = _neighbors; }
        }

        // Graph class
        public class Graph
        {
            public int V;
            public List<int>[] adj;

            public Graph(int v)
            {
                V = v;
                adj = new List<int>[v];
                for (int i = 0; i < v; i++)
                    adj[i] = new List<int>();
            }

            public void AddEdge(int v, int w)
            {
                adj[v].Add(w);
            }

            public void DFS(int v, bool[] visited, List<int> result)
            {
                visited[v] = true;
                result.Add(v);
                foreach (int neighbor in adj[v])
                {
                    if (!visited[neighbor])
                        DFS(neighbor, visited, result);
                }
            }

            public void BFS(int v, bool[] visited, List<int> result)
            {
                Queue<int> queue = new Queue<int>();
                visited[v] = true;
                queue.Enqueue(v);
                while (queue.Count != 0)
                {
                    v = queue.Dequeue();
                    result.Add(v);
                    foreach (int neighbor in adj[v])
                    {
                        if (!visited[neighbor])
                        {
                            visited[neighbor] = true;
                            queue.Enqueue(neighbor);
                        }
                    }
                }
            }
        }

        #endregion
        #region ARRAYS & STRINGS
        //------------------------------------------------------
        // ARRAYS & STRINGS
        //------------------------------------------------------
        //two sum (JOB APPLICATION)
        protected void TwoSum()
        {
            int[] nums = { 2, 7, 11, 15 };
            int target = 9;
            int[] result = TwoSumHelper(nums, target);
            lblTwoSum.Text = (result.Length == 0) ? "No two sum solution" : "Indices: " + string.Join(", ", result);
        }
        private int[] TwoSumHelper(int[] nums, int target)
        {
            Dictionary<int, int> map = new Dictionary<int, int>();
            for (int i = 0; i < nums.Length; i++)
            {
                int complement = target - nums[i];
                if (map.ContainsKey(complement))
                {
                    return new int[] { map[complement], i };
                }
                map[nums[i]] = i;
            }
            return new int[] { };
        }
        //three sum
        protected void ThreeSum()
        {
            int[] nums = { -1, 0, 1, 2, -1, -4 };
            List<List<int>> result = ThreeSumHelper(nums);
            lblThreeSum.Text = (result.Count == 0) ? "No three sum solution" : "Triplets:\n" + string.Join("\n", result.Select(triplet => string.Join(", ", triplet)));
        }
        private List<List<int>> ThreeSumHelper(int[] nums)
        {
            Array.Sort(nums);
            List<List<int>> result = new List<List<int>>();
            for (int i = 0; i < nums.Length - 2; i++)
            {
                if (i > 0 && nums[i] == nums[i - 1]) continue;
                int left = i + 1, right = nums.Length - 1;
                while (left < right)
                {
                    int sum = nums[i] + nums[left] + nums[right];
                    if (sum == 0)
                    {
                        result.Add(new List<int> { nums[i], nums[left], nums[right] });
                        while (left < right && nums[left] == nums[left + 1]) left++;
                        while (left < right && nums[right] == nums[right - 1]) right--;
                        left++;
                        right--;
                    }
                    else if (sum < 0) left++;
                    else right--;
                }
            }
            return result;
        }
        //kadane's algorithm for maximum subarray sum
        protected void KadanesAlgorithm()
        {
            int[] arr = { -2, 1, -3, 4, -1, 2, 1, -5, 4 };
            int maxSum = KadanesHelper(arr);
            lblKadanesAlgorithm.Text = "Maximum Subarray Sum: " + maxSum;
        }
        private int KadanesHelper(int[] arr)
        {
            int maxSoFar = arr[0];
            int maxEndingHere = arr[0];
            for (int i = 1; i < arr.Length; i++)
            {
                maxEndingHere = Math.Max(arr[i], maxEndingHere + arr[i]);
                maxSoFar = Math.Max(maxSoFar, maxEndingHere);
            }
            return maxSoFar;
        }
        //sliding window
        protected void SlidingWindow()
        {
            int[] arr = { 1, 3, -1, -3, 5, 3, 6, 7 };
            int k = 3;
            List<int> result = SlidingWindowHelper(arr, k);
            lblSlidingWindow.Text = "Max in each sliding window: " + string.Join(", ", result);
        }
        private List<int> SlidingWindowHelper(int[] arr, int k)
        {
            List<int> result = new List<int>();
            LinkedList<int> deque = new LinkedList<int>();
            for (int i = 0; i < arr.Length; i++)
            {
                if (deque.Count > 0 && deque.First.Value < i - k + 1)
                    deque.RemoveFirst();
                while (deque.Count > 0 && arr[deque.Last.Value] < arr[i])
                    deque.RemoveLast();
                deque.AddLast(i);
                if (i >= k - 1)
                    result.Add(arr[deque.First.Value]);
            }
            return result;
        }
        //longes Substring Without Repeating Characters
        private int ExpandAroundCenter(string s, int left, int right)
        {
            while (left >= 0 && right < s.Length && s[left] == s[right])
            {
                left--;
                right++;
            }
            return right - left - 1;
        }
        protected void LongestSubstringWithoutRepeatingCharacters()
        {
            string s = "abcabcbb";
            int result = LongestSubstringWithoutRepeatingCharactersHelper(s);
            lblLongestSubstringWithoutRepeatingCharacters.Text = "Length of Longest Substring Without Repeating Characters: " + result;
        }
        private int LongestSubstringWithoutRepeatingCharactersHelper(string s)
        {
            int n = s.Length, ans = 0;
            Dictionary<char, int> map = new Dictionary<char, int>();
            for (int j = 0, i = 0; j < n; j++)
            {
                if (map.ContainsKey(s[j]))
                {
                    i = Math.Max(map[s[j]], i);
                }
                ans = Math.Max(ans, j - i + 1);
                map[s[j]] = j + 1;
            }
            return ans;
        }
        //dutch national flag
        protected void DutchNationalFlag()
        {
            int[] arr = { 2, 0, 1, 2, 0, 1, 1 };
            DutchNationalFlagHelper(arr);
            lblDutchNationalFlag.Text = "Sorted array: " + string.Join(", ", arr);
        }
        private void DutchNationalFlagHelper(int[] arr)
        {
            int low = 0, mid = 0, high = arr.Length - 1;
            while (mid <= high)
            {
                if (arr[mid] == 0)
                {
                    Swap(arr, low, mid);
                    low++;
                    mid++;
                }
                else if (arr[mid] == 1)
                {
                    mid++;
                }
                else
                {
                    Swap(arr, mid, high);
                    high--;
                }
            }
        }
        private void Swap(int[] arr, int i, int j)
        {
            int temp = arr[i];
            arr[i] = arr[j];
            arr[j] = temp;
        }
        //product of array except self
        protected void ProductOfArrayExceptSelf()
        {
            int[] nums = { 1, 2, 3, 4 };
            int[] result = ProductOfArrayExceptSelfHelper(nums);
            lblProductOfArrayExceptSelf.Text = "Product array except self: " + string.Join(", ", result);
        }
        private int[] ProductOfArrayExceptSelfHelper(int[] nums)
        {
            int n = nums.Length;
            int[] result = new int[n];
            result[0] = 1;
            for (int i = 1; i < n; i++)
            {
                result[i] = result[i - 1] * nums[i - 1];
            }
            int rightProduct = 1;
            for (int i = n - 1; i >= 0; i--)
            {
                result[i] *= rightProduct;
                rightProduct *= nums[i];
            }
            return result;
        }
        //Trapping Rain Water
        protected void TrappingRainWater()
        {
            int[] height = { 0, 1, 0, 2, 1, 0, 1, 3, 2, 1, 2, 1 };
            int result = TrappingRainWaterHelper(height);
            lblTrappingRainWater.Text = "Trapped Rain Water: " + result;
        }
        private int TrappingRainWaterHelper(int[] height)
        {
            int left = 0, right = height.Length - 1;
            int leftMax = 0, rightMax = 0;
            int waterTrapped = 0;
            while (left < right)
            {
                if (height[left] < height[right])
                {
                    if (height[left] >= leftMax)
                        leftMax = height[left];
                    else
                        waterTrapped += leftMax - height[left];
                    left++;
                }
                else
                {
                    if (height[right] >= rightMax)
                        rightMax = height[right];
                    else
                        waterTrapped += rightMax - height[right];
                    right--;
                }
            }
            return waterTrapped;
        }
        //Logest Palindromic Substring
        protected void LongestPalindromicSubstring()
        {
            string s = "babad";
            string result = LongestPalindromicSubstringHelper(s);
            lblLongestPalindromicSubstring.Text = "Longest Palindromic Substring: " + result;
        }
        private string LongestPalindromicSubstringHelper(string s)
        {
            if (string.IsNullOrEmpty(s)) return "";
            int start = 0, end = 0;
            for (int i = 0; i < s.Length; i++)
            {
                int len1 = ExpandAroundCenter(s, i, i);
                int len2 = ExpandAroundCenter(s, i, i + 1);
                int len = Math.Max(len1, len2);
                if (len > end - start)
                {
                    start = i - (len - 1) / 2;

                    end = i + len / 2;
                }
            }
            return s.Substring(start, end - start + 1);
        }
        #endregion
        #region LINKED LISTS
        //-------------------------------------------------------
        //LINKED LISTS
        //-------------------------------------------------------
        //Reverse Linked List Iterative (JOB APPLICATION)
        protected void ReverseLinkedListIterative()
        {
            ListNode head = new ListNode(1);
            head.next = new ListNode(2);
            head.next.next = new ListNode(3);
            head.next.next.next = new ListNode(4);
            head.next.next.next.next = new ListNode(5);
            ListNode reversedHead = ReverseLinkedListIterativeHelper(head);
            lblReverseLinkedListIterative.Text = "Reversed Linked List: " + LinkedListToString(reversedHead);
        }
        private ListNode ReverseLinkedListIterativeHelper(ListNode head)
        {
            ListNode prev = null;
            ListNode current = head;
            while (current != null)
            {
                ListNode nextTemp = current.next;
                current.next = prev;
                prev = current;
                current = nextTemp;
            }
            return prev;
        }
        //Reverse Linked List Recursive
        protected void ReverseLinkedListRecursive()
        {
            ListNode head = new ListNode(1);
            head.next = new ListNode(2);
            head.next.next = new ListNode(3);
            head.next.next.next = new ListNode(4);
            head.next.next.next.next = new ListNode(5);
            ListNode reversedHead = ReverseLinkedListRecursiveHelper(head);
            lblReverseLinkedListRecursive.Text = "Reversed Linked List: " + LinkedListToString(reversedHead);
        }
        private ListNode ReverseLinkedListRecursiveHelper(ListNode head)
        {
            if (head == null || head.next == null) return head;
            ListNode p = ReverseLinkedListRecursiveHelper(head.next);
            head.next.next = head;
            head.next = null;
            return p;
        }
        private string LinkedListToString(ListNode head)
        {
            List<string> values = new List<string>();
            while (head != null)
            {
                values.Add(head.val.ToString());
                head = head.next;
            }
            return string.Join(" -> ", values);
        }
        //Detect Cycle in Linked List
        protected void DetectCycleInLinkedList()
        {
            ListNode head = new ListNode(3);
            head.next = new ListNode(2);
            head.next.next = new ListNode(0);
            head.next.next.next = new ListNode(-4);
            head.next.next.next.next = head.next; // Create a cycle
            bool hasCycle = DetectCycleInLinkedListHelper(head);
            lblDetectCycleInLinkedList.Text = hasCycle ? "Cycle detected in linked list" : "No cycle in linked list";
        }
        private bool DetectCycleInLinkedListHelper(ListNode head)
        {
            if (head == null) return false;
            ListNode slow = head;
            ListNode fast = head;
            while (fast != null && fast.next != null)
            {
                slow = slow.next;
                fast = fast.next.next;
                if (slow == fast) return true;
            }
            return false;
        }
       
        //LRU Cache
        protected void LRUCacheDemo()
        {
            LRUCache lruCache = new LRUCache(2);
            lruCache.Put(1, 1);
            lruCache.Put(2, 2);
            int val1 = lruCache.Get(1);    // returns 1
            lruCache.Put(3, 3);             // evicts key 2
            int val2 = lruCache.Get(2);    // returns -1 (not found)
            lruCache.Put(4, 4);             // evicts key 1
            int val3 = lruCache.Get(1);    // returns -1 (not found)
            int val4 = lruCache.Get(3);    // returns 3
            int val5 = lruCache.Get(4);    // returns 4
            lblLRUCache.Text = $"Get(1): {val1}, Get(2): {val2}, Get(1): {val3}, Get(3): {val4}, Get(4): {val5}";
        }
        //LRU Cache - HashMap + Doubly Linked List (JOB APPLICATION)
        public class LRUCache
        {
            private int capacity;
            private Dictionary<int, DLinkedNode> cache;
            private DLinkedNode head, tail;
            private int size;
            public LRUCache(int capacity)
            {
                this.capacity = capacity;
                cache = new Dictionary<int, DLinkedNode>();
                head = new DLinkedNode();
                tail = new DLinkedNode();
                head.next = tail;
                tail.prev = head;
                size = 0;
            }
            public int Get(int key)
            {
                if (!cache.ContainsKey(key))
                    return -1;
                DLinkedNode node = cache[key];
                MoveToHead(node);
                return node.value;
            }
            public void Put(int key, int value)
            {
                if (cache.ContainsKey(key))
                {
                    DLinkedNode node = cache[key];
                    node.value = value;
                    MoveToHead(node);
                }
                else
                {
                    DLinkedNode newNode = new DLinkedNode(key, value);
                    cache[key] = newNode;
                    AddToHead(newNode);
                    size++;
                    if (size > capacity)
                    {
                        DLinkedNode tail = RemoveTail();
                        cache.Remove(tail.key);
                        size--;
                    }
                }
            }
            private void AddToHead(DLinkedNode node)
            {
                node.prev = head;
                node.next = head.next;
                head.next.prev = node;
                head.next = node;
            }
            private void RemoveNode(DLinkedNode node)
            {
                node.prev.next = node.next;
                node.next.prev = node.prev;
            }
            private void MoveToHead(DLinkedNode node)
            {
                RemoveNode(node);
                AddToHead(node);
            }
            private DLinkedNode RemoveTail()
            {
                DLinkedNode res = tail.prev;
                RemoveNode(res);
                return res;
            }
            public class DLinkedNode
            {
                public int key;
                public int value;
                public DLinkedNode prev;
                public DLinkedNode next;
                public DLinkedNode() { }
                public DLinkedNode(int _key, int _value)
                {
                    key = _key;
                    value = _value;
                }
            }
        }
        //Find Middle Node - Fast/slow pointers
        protected void FindMiddleNode()
        {
            ListNode head = new ListNode(1);
            head.next = new ListNode(2);
            head.next.next = new ListNode(3);
            head.next.next.next = new ListNode(4);
            head.next.next.next.next = new ListNode(5);
            ListNode middleNode = FindMiddleNodeHelper(head);
            lblFindMiddleNode.Text = "Middle Node Value: " + (middleNode != null ? middleNode.val.ToString() : "List is empty");
        }
        private ListNode FindMiddleNodeHelper(ListNode head)
        {
            if (head == null) return null;
            ListNode slow = head;
            ListNode fast = head;
            while (fast != null && fast.next != null)
            {
                slow = slow.next;
                fast = fast.next.next;
            }
            return slow;
        }
        #endregion
        #region TREES & GRAPHS
        //-------------------------------------------------------
        //Threes & Graphs
        //-------------------------------------------------------
        // Binary Search Algorithm
        protected void BinarySearch()
        {
            int[] numbers = { 2, 3, 4, 10, 40 };
            int n = numbers.Length;
            int x = 10;
            int result = BinarySearchHelper(numbers, 0, n - 1, x);
            lblBinarySearch.Text = (result == -1) ? "Element not present in array" : "Element found at index " + result;
        }
        private int BinarySearchHelper(int[] arr, int l, int r, int x)
        {
            if (r >= l)
            {
                int mid = l + (r - l) / 2;
                if (arr[mid] == x)
                    return mid;
                if (arr[mid] > x)
                    return BinarySearchHelper(arr, l, mid - 1, x);
                return BinarySearchHelper(arr, mid + 1, r, x);
            }
            return -1;
        }
        // Binary Tree Traversals - Inorder
        protected void InorderTraversalTree()
        {
            TreeNode root = new TreeNode(1);
            root.left = new TreeNode(2);
            root.right = new TreeNode(3);
            root.left.left = new TreeNode(4);
            root.left.right = new TreeNode(5);
            List<int> result = new List<int>();
            InorderHelper(root, result);
            lblInorderTraversalTree.Text = "Inorder Traversal: " + string.Join(", ", result);
        }
        private void InorderHelper(TreeNode node, List<int> result)
        {
            if (node != null)
            {
                InorderHelper(node.left, result);
                result.Add(node.data);
                InorderHelper(node.right, result);
            }
        }
        //Binary Tree Traversals - Preorder
        protected void PreorderTraversal()
        {
            TreeNode root = new TreeNode(1);
            root.left = new TreeNode(2);
            root.right = new TreeNode(3);
            root.left.left = new TreeNode(4);
            root.left.right = new TreeNode(5);
            List<int> result = new List<int>();
            PreorderHelper(root, result);
            lblPreOrderTraversal.Text = "Preorder Traversal: " + string.Join(", ", result);
        }
        private void PreorderHelper(TreeNode node, List<int> result)
        {
            if (node != null)
            {
                result.Add(node.data);
                PreorderHelper(node.left, result);
                PreorderHelper(node.right, result);
            }
        }
        //Binary Tree Traversals - Postorder
        protected void PostorderTraversal()
        {
            TreeNode root = new TreeNode(1);
            root.left = new TreeNode(2);
            root.right = new TreeNode(3);
            root.left.left = new TreeNode(4);
            root.left.right = new TreeNode(5);
            List<int> result = new List<int>();
            PostorderHelper(root, result);
            lblPostOrderTraversal.Text = "Postorder Traversal: " + string.Join(", ", result);
        }
        private void PostorderHelper(TreeNode node, List<int> result)
        {
            if (node != null)
            {
                PostorderHelper(node.left, result);
                PostorderHelper(node.right, result);
                result.Add(node.data);
            }
        }
        // Level Order Traversal - BFS con queue
        protected void LevelOrderTraversal()
        {
            TreeNode root = new TreeNode(1);
            root.left = new TreeNode(2);
            root.right = new TreeNode(3);
            root.left.left = new TreeNode(4);
            root.left.right = new TreeNode(5);
            List<List<int>> result = LevelOrderHelper(root);
            lblLevelOrderTraversal.Text = "Level Order Traversal:\n" + string.Join("\n", result.Select(level => string.Join(", ", level)));
        }
        private List<List<int>> LevelOrderHelper(TreeNode root)
        {
            List<List<int>> result = new List<List<int>>();
            if (root == null) return result;
            Queue<TreeNode> queue = new Queue<TreeNode>();
            queue.Enqueue(root);
            while (queue.Count > 0)
            {
                int levelSize = queue.Count;
                List<int> currentLevel = new List<int>();
                for (int i = 0; i < levelSize; i++)
                {
                    TreeNode node = queue.Dequeue();
                    currentLevel.Add(node.data);
                    if (node.left != null) queue.Enqueue(node.left);
                    if (node.right != null) queue.Enqueue(node.right);
                }
                result.Add(currentLevel);
            }
            return result;
        }
        //Lowest Common Ancestor (LCA) (JOB APPLICATION)
        protected void LowestCommonAncestor()
        {
            TreeNode root = new TreeNode(3);
            root.left = new TreeNode(5);
            root.right = new TreeNode(1);
            root.left.left = new TreeNode(6);
            root.left.right = new TreeNode(2);
            root.right.left = new TreeNode(0);
            root.right.right = new TreeNode(8);
            root.left.right.left = new TreeNode(7);
            root.left.right.right = new TreeNode(4);
            TreeNode p = root.left; // Node with value 5
            TreeNode q = root.right; // Node with value 1
            TreeNode lca = LowestCommonAncestorHelper(root, p, q);
            lblLowestCommonAncestor.Text = "LCA of " + p.data + " and " + q.data + " is: " + (lca != null ? lca.data.ToString() : "Not found");
        }
        private TreeNode LowestCommonAncestorHelper(TreeNode root, TreeNode p, TreeNode q)
        {
            if (root == null || root == p || root == q) return root;
            TreeNode left = LowestCommonAncestorHelper(root.left, p, q);
            TreeNode right = LowestCommonAncestorHelper(root.right, p, q);
            if (left != null && right != null) return root;
            return left ?? right;
        }
        // Validate BST
        protected void ValidateBST()
        {
            TreeNode root = new TreeNode(2);
            root.left = new TreeNode(1);
            root.right = new TreeNode(3);
            bool isValid = ValidateBSTHelper(root, null, null);
            lblValidateBST.Text = isValid ? "The tree is a valid BST" : "The tree is not a valid BST";
        }
        private bool ValidateBSTHelper(TreeNode node, int? min, int? max)
        {
            if (node == null) return true;
            if ((min.HasValue && node.data <= min.Value) || (max.HasValue && node.data >= max.Value))
                return false;
            return ValidateBSTHelper(node.left, min, node.data) && ValidateBSTHelper(node.right, node.data, max);
        }
        //Serialize/Deserialize Tree
        protected void SerializeDeserializeTree()
        {
            TreeNode root = new TreeNode(1);
            root.left = new TreeNode(2);
            root.right = new TreeNode(3);
            root.right.left = new TreeNode(4);
            root.right.right = new TreeNode(5);
            string serialized = Serialize(root);
            TreeNode deserializedRoot = Deserialize(serialized);
            lblSerializeDeserializeTree.Text = "Serialized: " + serialized + "\nDeserialized Root Value: " + (deserializedRoot != null ? deserializedRoot.data.ToString() : "null");
        }
        private string Serialize(TreeNode root)
        {
            if (root == null) return "null";
            return root.data + "," + Serialize(root.left) + "," + Serialize(root.right);
        }
        private TreeNode Deserialize(string data)
        {
            Queue<string> nodes = new Queue<string>(data.Split(','));
            return DeserializeHelper(nodes);
        }
        private TreeNode DeserializeHelper(Queue<string> nodes)
        {
            if (nodes.Count == 0) return null;
            string val = nodes.Dequeue();
            if (val == "null") return null;
            TreeNode node = new TreeNode(int.Parse(val));
            node.left = DeserializeHelper(nodes);
            node.right = DeserializeHelper(nodes);
            return node;
        }
        //Number of Islands - DFS/BFS (JOB APPLICATION)
        protected void NumberOfIslands()
        {
            char[][] grid = new char[][]
            {
                new char[] { '1', '1', '0', '0', '0' },
                new char[] { '1', '1', '0', '0', '0' },
                new char[] { '0', '0', '1', '0', '0' },
                new char[] { '0', '0', '0', '1', '1' }
            };
            int count = NumberOfIslandsHelper(grid);
            lblNumberOfIslands.Text = "Number of Islands: " + count;
        }
        private int NumberOfIslandsHelper(char[][] grid)
        {
            if (grid == null || grid.Length == 0) return 0;
            int numIslands = 0;
            int rows = grid.Length;
            int cols = grid[0].Length;
            for (int i = 0; i < rows; i++)
            {
                for (int j = 0; j < cols; j++)
                {
                    if (grid[i][j] == '1')
                    {
                        numIslands++;
                        DFS(grid, i, j);
                    }
                }
            }
            return numIslands;
        }
        private void DFS(char[][] grid, int i, int j)
        {
            int rows = grid.Length;
            int cols = grid[0].Length;
            if (i < 0 || j < 0 || i >= rows || j >= cols || grid[i][j] == '0') return;
            grid[i][j] = '0'; // Mark as visited
            DFS(grid, i + 1, j);
            DFS(grid, i - 1, j);
            DFS(grid, i, j + 1);
            DFS(grid, i, j - 1);
        }
        //Word Ladder - BFS
        protected void WordLadder()
        {
            string beginWord = "hit";
            string endWord = "cog";
            List<string> wordList = new List<string> { "hot", "dot", "dog", "lot", "log", "cog" };
            int length = WordLadderHelper(beginWord, endWord, wordList);
            lblWordLadder.Text = length > 0 ? "Length of shortest transformation sequence: " + length : "No transformation sequence found";
        }
        private int WordLadderHelper(string beginWord, string endWord, List<string> wordList)
        {
            HashSet<string> wordSet = new HashSet<string>(wordList);
            if (!wordSet.Contains(endWord)) return 0;

            // Usar clase auxiliar en lugar de tupla
            Queue<WordNode> queue = new Queue<WordNode>();
            queue.Enqueue(new WordNode(beginWord, 1));

            while (queue.Count > 0)
            {
                WordNode current = queue.Dequeue();
                string currentWord = current.Word;
                int length = current.Length;

                if (currentWord == endWord) return length;

                char[] charArray = currentWord.ToCharArray();
                for (int i = 0; i < charArray.Length; i++)
                {
                    char originalChar = charArray[i];
                    for (char c = 'a'; c <= 'z'; c++)
                    {
                        if (c == originalChar) continue;
                        charArray[i] = c;
                        string newWord = new string(charArray);
                        if (wordSet.Contains(newWord))
                        {
                            queue.Enqueue(new WordNode(newWord, length + 1));
                            wordSet.Remove(newWord);
                        }
                    }
                    charArray[i] = originalChar;
                }
            }
            return 0;
        }

        // Agregar esta clase auxiliar dentro de la región AUXILIARY CLASSES (al inicio del código):
        private class WordNode
        {
            public string Word { get; set; }
            public int Length { get; set; }

            public WordNode(string word, int length)
            {
                Word = word;
                Length = length;
            }
        }
        //Course Schedule - Topological Sort (Kahn's)
        protected void CourseSchedule()
        {
            int numCourses = 4;
            int[][] prerequisites = new int[][]
            {
                new int[] {1, 0},
                new int[] {2, 1},
                new int[] {3, 2}
            };
            bool canFinish = CourseScheduleHelper(numCourses, prerequisites);
            lblCourseSchedule.Text = canFinish ? "All courses can be finished" : "Not all courses can be finished";
        }
        private bool CourseScheduleHelper(int numCourses, int[][] prerequisites)
        {
            List<int>[] graph = new List<int>[numCourses];
            int[] inDegree = new int[numCourses];
            for (int i = 0; i < numCourses; i++)
                graph[i] = new List<int>();
            foreach (var pre in prerequisites)
            {
                graph[pre[1]].Add(pre[0]);
                inDegree[pre[0]]++;
            }
            Queue<int> queue = new Queue<int>();
            for (int i = 0; i < numCourses; i++)
            {
                if (inDegree[i] == 0)
                    queue.Enqueue(i);
            }
            int visited = 0;
            while (queue.Count > 0)
            {
                int course = queue.Dequeue();
                visited++;
                foreach (var neighbor in graph[course])
                {
                    inDegree[neighbor]--;
                    if (inDegree[neighbor] == 0)
                        queue.Enqueue(neighbor);
                }
            }
            return visited == numCourses;
        }
        //clone graph - DFS/BFS
        protected void CloneGraph()
        {
            Node node = new Node(1);
            node.neighbors.Add(new Node(2));
            node.neighbors.Add(new Node(3));
            Node clonedNode = CloneGraphHelper(node);
            lblCloneGraph.Text = "Cloned Graph Node Value: " + (clonedNode != null ? clonedNode.val.ToString() : "null");
        }
        private Node CloneGraphHelper(Node node)
        {
            if (node == null) return null;
            Dictionary<Node, Node> map = new Dictionary<Node, Node>();
            return CloneDFS(node, map);
        }
        private Node CloneDFS(Node node, Dictionary<Node, Node> map)
        {
            if (map.ContainsKey(node)) return map[node];
            Node clone = new Node(node.val);
            map[node] = clone;
            foreach (var neighbor in node.neighbors)
            {
                clone.neighbors.Add(CloneDFS(neighbor, map));
            }
            return clone;
        }
        // Prim's Algorithm for Minimum Spanning Tree
        protected void PrimsAlgorithm()
        {
            int V = 5;
            int[,] graph = new int[,] {
                { 0, 2, 0, 6, 0 },
                { 2, 0, 3, 8, 5 },
                { 0, 3, 0, 0, 7 },
                { 6, 8, 0, 0, 9 },
                { 0, 5, 7, 9, 0 }
            };
            int[] parent = PrimsHelper(graph);
            lblPrimsAlgorithm.Text = "Edge \tWeight\n";
            for (int i = 1; i < V; i++)
                lblPrimsAlgorithm.Text += parent[i] + " - " + i + "\t" + graph[i, parent[i]] + "\n";
        }
        private int[] PrimsHelper(int[,] graph)
        {
            int V = graph.GetLength(0);
            int[] parent = new int[V];
            int[] key = new int[V];
            bool[] mstSet = new bool[V];
            for (int i = 0; i < V; i++)
            {
                key[i] = int.MaxValue;
                mstSet[i] = false;
            }
            key[0] = 0;
            parent[0] = -1;
            for (int count = 0; count < V - 1; count++)
            {
                int u = MinKey(key, mstSet);
                mstSet[u] = true;
                for (int v = 0; v < V; v++)
                {
                    if (graph[u, v] != 0 && mstSet[v] == false && graph[u, v] < key[v])
                    {
                        parent[v] = u;
                        key[v] = graph[u, v];
                    }
                }
            }
            return parent;
        }
        private int MinKey(int[] key, bool[] mstSet)
        {
            int min = int.MaxValue, min_index = -1;
            for (int v = 0; v < key.Length; v++)
            {
                if (mstSet[v] == false && key[v] < min)
                {
                    min = key[v];
                    min_index = v;
                }
            }
            return min_index;
        }
        //tree traversal preorder
        protected void PreOrderTraversal()
        {
            TreeNode root = new TreeNode(1);
            root.left = new TreeNode(2);
            root.right = new TreeNode(3);
            root.left.left = new TreeNode(4);
            root.left.right = new TreeNode(5);
            List<int> result = new List<int>();
            PreOrderHelper(root, result);
            lblPreOrderTraversal.Text = "Pre-order Traversal: " + string.Join(", ", result);
        }
        private void PreOrderHelper(TreeNode node, List<int> result)
        {
            if (node != null)
            {
                result.Add(node.data);
                PreOrderHelper(node.left, result);
                PreOrderHelper(node.right, result);
            }
        }
        //tree traversal postorder
        protected void PostOrderTraversal()
        {
            TreeNode root = new TreeNode(1);
            root.left = new TreeNode(2);
            root.right = new TreeNode(3);
            root.left.left = new TreeNode(4);
            root.left.right = new TreeNode(5);
            List<int> result = new List<int>();
            PostOrderHelper(root, result);
            lblPostOrderTraversal.Text = "Post-order Traversal: " + string.Join(", ", result);
        }
        private void PostOrderHelper(TreeNode node, List<int> result)
        {
            if (node != null)
            {
                PostOrderHelper(node.left, result);
                PostOrderHelper(node.right, result);
                result.Add(node.data);
            }
        }
        //graph traversal breadth first search (BFS)
        protected void BreadthFirstSearch()
        {
            Graph graph = new Graph(5);
            graph.AddEdge(0, 1);
            graph.AddEdge(0, 2);
            graph.AddEdge(1, 3);
            graph.AddEdge(1, 4);
            List<int> result = new List<int>();
            bool[] visited = new bool[graph.V];
            graph.BFS(0, visited, result);
            lblBreadthFirstSearch.Text = "BFS Traversal: " + string.Join(", ", result);
        }
        #endregion
        #region DYNAMIC PROGRAMMING
        //-------------------------------------------------------
        //Dynamic Programming
        //-------------------------------------------------------
        //recursion example: Fibonacci sequence

        protected void Fibonacci()
        {
            int n = 10; // Number of terms in Fibonacci sequence
            List<int> fibSequence = new List<int>();
            for (int i = 0; i < n; i++)
            {
                fibSequence.Add(FibonacciHelper(i));
            }
            lblFibonacci.Text = "Fibonacci Sequence: " + string.Join(", ", fibSequence);
        }
        private int FibonacciHelper(int n)
        {
            if (n <= 1)
                return n;
            return FibonacciHelper(n - 1) + FibonacciHelper(n - 2);
        }
        // Euclidean algorithm for GCD
        protected void EuclideansAlgorithm()
        {
            int a = 56, b = 98;
            int gcd = GCDHelper(a, b);
            lblEuclideansAlgorithm.Text = "GCD of " + a + " and " + b + " is " + gcd;
        }
        private int GCDHelper(int a, int b)
        {
            if (b == 0)
                return a;
            return GCDHelper(b, a % b);
        }
        //Climbing Stairs
        protected void ClimbingStairs()
        {
            int n = 5; // Number of stairs
            int ways = ClimbingStairsHelper(n);
            lblClimbingStairs.Text = "Number of ways to climb " + n + " stairs: " + ways;
        }
        private int ClimbingStairsHelper(int n)
        {
            if (n <= 1) return 1;
            int[] dp = new int[n + 1];
            dp[0] = 1;
            dp[1] = 1;
            for (int i = 2; i <= n; i++)
            {
                dp[i] = dp[i - 1] + dp[i - 2];
            }
            return dp[n];
        }
        //Coin Change - Unbounded knapsack (JOB APPLICATION)
        protected void CoinChange()
        {
            int[] coins = { 1, 2, 5 };
            int amount = 11;
            int ways = CoinChangeHelper(coins, amount);
            lblCoinChange.Text = "Number of ways to make change for " + amount + ": " + ways;
        }
        private int CoinChangeHelper(int[] coins, int amount)
        {
            int[] dp = new int[amount + 1];
            dp[0] = 1;
            for (int i = 1; i <= amount; i++)
            {
                foreach (var coin in coins)
                {
                    if (i - coin >= 0)
                    {
                        dp[i] += dp[i - coin];
                    }
                }
            }
            return dp[amount];
        }
        //Longest Common Subsequence (LCS)
        protected void LongestCommonSubsequence()
        {
            string text1 = "AGGTAB";
            string text2 = "GXTXAYB";
            int length = LongestCommonSubsequenceHelper(text1, text2);
            lblLongestCommonSubsequence.Text = "Length of Longest Common Subsequence: " + length;
        }
        private int LongestCommonSubsequenceHelper(string text1, string text2)
        {
            int m = text1.Length;
            int n = text2.Length;
            int[,] dp = new int[m + 1, n + 1];
            for (int i = 1; i <= m; i++)
            {
                for (int j = 1; j <= n; j++)
                {
                    if (text1[i - 1] == text2[j - 1])
                        dp[i, j] = dp[i - 1, j - 1] + 1;
                    else
                        dp[i, j] = Math.Max(dp[i - 1, j], dp[i, j - 1]);
                }
            }
            return dp[m, n];
        }
        //Longest Increasing Subsequence (LIS) - O(n log n)
        protected void LongestIncreasingSubsequence()
        {
            int[] nums = { 10, 9, 2, 5, 3, 7, 101, 18 };
            int length = LongestIncreasingSubsequenceHelper(nums);
            lblLongestIncreasingSubsequence.Text = "Length of Longest Increasing Subsequence: " + length;
        }
        private int LongestIncreasingSubsequenceHelper(int[] nums)
        {
            if (nums.Length == 0) return 0;
            List<int> lis = new List<int>();
            foreach (var num in nums)
            {
                int index = lis.BinarySearch(num);
                if (index < 0) index = ~index;
                if (index == lis.Count)
                    lis.Add(num);
                else
                    lis[index] = num;
            }
            return lis.Count;
        }
        //Edit Distance - Levenshtein
        protected void EditDistance()
        {
            string word1 = "horse";
            string word2 = "ros";
            int distance = EditDistanceHelper(word1, word2);
            lblEditDistance.Text = "Edit Distance between \"" + word1 + "\" and \"" + word2 + "\": " + distance;
        }
        private int EditDistanceHelper(string word1, string word2)
        {
            int m = word1.Length;
            int n = word2.Length;
            int[,] dp = new int[m + 1, n + 1];
            for (int i = 0; i <= m; i++)
                dp[i, 0] = i;
            for (int j = 0; j <= n; j++)
                dp[0, j] = j;
            for (int i = 1; i <= m; i++)
            {
                for (int j = 1; j <= n; j++)
                {
                    if (word1[i - 1] == word2[j - 1])
                        dp[i, j] = dp[i - 1, j - 1];
                    else
                        dp[i, j] = Math.Min(Math.Min(dp[i - 1, j] + 1, dp[i, j - 1] + 1), dp[i - 1, j - 1] + 1);
                }
            }
            return dp[m, n];
        }
        //House Robber - DP
        protected void HouseRobber()
        {
            int[] nums = { 1, 2, 3, 1 };
            int maxAmount = HouseRobberHelper(nums);
            lblHouseRobber.Text = "Maximum amount that can be robbed: " + maxAmount;
        }
        private int HouseRobberHelper(int[] nums)
        {
            if (nums.Length == 0) return 0;
            if (nums.Length == 1) return nums[0];
            int[] dp = new int[nums.Length];
            dp[0] = nums[0];
            dp[1] = Math.Max(nums[0], nums[1]);
            for (int i = 2; i < nums.Length; i++)
            {
                dp[i] = Math.Max(dp[i - 1], dp[i - 2] + nums[i]);
            }
            return dp[nums.Length - 1];
        }
        //0/1 Knapsack
        protected void Knapsack()
        {
            int[] weights = { 1, 2, 3 };
            int[] values = { 10, 15, 40 };
            int capacity = 6;
            int maxValue = KnapsackHelper(weights, values, capacity);
            lblKnapsack.Text = "Maximum value in Knapsack: " + maxValue;
        }
        private int KnapsackHelper(int[] weights, int[] values, int capacity)
        {
            int n = weights.Length;
            int[,] dp = new int[n + 1, capacity + 1];
            for (int i = 1; i <= n; i++)
            {
                for (int w = 0; w <= capacity; w++)
                {
                    if (weights[i - 1] <= w)
                        dp[i, w] = Math.Max(dp[i - 1, w], dp[i - 1, w - weights[i - 1]] + values[i - 1]);
                    else
                        dp[i, w] = dp[i - 1, w];
                }
            }
            return dp[n, capacity];
        }
        //Word Break - DP + Hash
        protected void WordBreak()
        {
            string s = "leetcode";
            List<string> wordDict = new List<string> { "leet", "code" };
            bool canBreak = WordBreakHelper(s, wordDict);
            lblWordBreak.Text = canBreak ? "The string can be segmented" : "The string cannot be segmented";
        }
        private bool WordBreakHelper(string s, List<string> wordDict)
        {
            HashSet<string> wordSet = new HashSet<string>(wordDict);
            bool[] dp = new bool[s.Length + 1];
            dp[0] = true;
            for (int i = 1; i <= s.Length; i++)
            {
                for (int j = 0; j < i; j++)
                {
                    if (dp[j] && wordSet.Contains(s.Substring(j, i - j)))
                    {
                        dp[i] = true;
                        break;
                    }
                }
            }
            return dp[s.Length];
        }
        #endregion
        #region BINARY SEARCH
        //-------------------------------------------------------
        //BINARY SEARCH
        //-------------------------------------------------------
        // seaching algorithm depth first search (DFS)
        protected void DepthFirstSearch()
        {
            Graph graph = new Graph(5);
            graph.AddEdge(0, 1);
            graph.AddEdge(0, 2);
            graph.AddEdge(1, 3);
            graph.AddEdge(1, 4);
            List<int> result = new List<int>();
            bool[] visited = new bool[graph.V];
            graph.DFS(0, visited, result);
            lblDepthFirstSearch.Text = "DFS Traversal: " + string.Join(", ", result);
        }
        //searching algorithm linear search
        protected void LinearSearch()
        {
            int[] numbers = { 2, 3, 4, 10, 40 };
            int x = 10;
            int result = LinearSearchHelper(numbers, x);
            lblLinearSearch.Text = (result == -1) ? "Element not present in array" : "Element found at index " + result;
        }
        private int LinearSearchHelper(int[] arr, int x)
        {
            for (int i = 0; i < arr.Length; i++)
            {
                if (arr[i] == x)
                    return i;
            }
            return -1;
        }
        //Find Minimum in Rotated Sorted Array
        protected void FindMinInRotatedSortedArray()
        {
            int[] nums = { 3, 4, 5, 1, 2 };
            int min = FindMinHelper(nums);
            lblFindMinInRotatedSortedArray.Text = "Minimum element in rotated sorted array: " + min;
        }
        private int FindMinHelper(int[] nums)
        {
            int left = 0, right = nums.Length - 1;
            while (left < right)
            {
                int mid = left + (right - left) / 2;
                if (nums[mid] > nums[right])
                    left = mid + 1;
                else
                    right = mid;
            }
            return nums[left];
        }
        //find peak element
        protected void FindPeakElement()
        {
            int[] nums = { 1, 2, 3, 1 };
            int peakIndex = FindPeakHelper(nums);
            lblFindPeakElement.Text = "Index of a peak element: " + peakIndex;
        }
        private int FindPeakHelper(int[] nums)
        {
            int left = 0, right = nums.Length - 1;
            while (left < right)
            {
                int mid = left + (right - left) / 2;
                if (nums[mid] < nums[mid + 1])
                    left = mid + 1;
                else
                    right = mid;
            }
            return left;
        }
        //find first and last position of element in sorted array
        protected void FindFirstAndLastPosition()
        {
            int[] nums = { 5, 7, 7, 8, 8, 10 };
            int target = 8;
            int[] positions = FindFirstAndLastHelper(nums, target);
            lblFindFirstAndLastPosition.Text = "First and Last Position of " + target + ": [" + positions[0] + ", " + positions[1] + "]";
        }
        private int[] FindFirstAndLastHelper(int[] nums, int target)
        {
            int first = FindBound(nums, target, true);
            if (first == -1) return new int[] { -1, -1 };
            int last = FindBound(nums, target, false);
            return new int[] { first, last };
        }
        //Median of Two Sorted Arrays - O(log(min(n,m)))
        private int FindBound(int[] nums, int target, bool isFirst)
        {
            int left = 0, right = nums.Length - 1;
            int bound = -1;
            while (left <= right)
            {
                int mid = left + (right - left) / 2;
                if (nums[mid] == target)
                {
                    bound = mid;
                    if (isFirst)
                        right = mid - 1;
                    else
                        left = mid + 1;
                }
                else if (nums[mid] < target)
                {
                    left = mid + 1;
                }
                else
                {
                    right = mid - 1;
                }
            }
            return bound;
        }
        #endregion
        #region BACKTRACKING
        //-------------------------------------------------------
        //BACKTRACKING
        //-------------------------------------------------------
        //Permutations - Backtracking
        protected void Permutations()
        {
            int[] nums = { 1, 2, 3 };
            List<IList<int>> result = new List<IList<int>>();
            bool[] used = new bool[nums.Length];
            PermutationsHelper(nums, new List<int>(), used, result);
            lblPermutations.Text = "Permutations:\n" + string.Join("\n", result.Select(p => "[" + string.Join(", ", p) + "]"));
        }
        private void PermutationsHelper(int[] nums, List<int> current, bool[] used, List<IList<int>> result)
        {
            if (current.Count == nums.Length)
            {
                result.Add(new List<int>(current));
                return;
            }
            for (int i = 0; i < nums.Length; i++)
            {
                if (used[i]) continue;
                used[i] = true;
                current.Add(nums[i]);
                PermutationsHelper(nums, current, used, result);
                used[i] = false;
                current.RemoveAt(current.Count - 1);
            }
        }
        //Combination Sum - Backtracking
        protected void CombinationSum()
        {
            int[] candidates = { 2, 3, 6, 7 };
            int target = 7;
            List<IList<int>> result = new List<IList<int>>();
            CombinationSumHelper(candidates, target, 0, new List<int>(), result);
            lblCombinationSum.Text = "Combination Sum:\n" + string.Join("\n", result.Select(c => "[" + string.Join(", ", c) + "]"));
        }
        private void CombinationSumHelper(int[] candidates, int target, int start, List<int> current, List<IList<int>> result)
        {
            if (target == 0)
            {
                result.Add(new List<int>(current));
                return;
            }
            if (target < 0) return;
            for (int i = start; i < candidates.Length; i++)
            {
                current.Add(candidates[i]);
                CombinationSumHelper(candidates, target - candidates[i], i, current, result);
                current.RemoveAt(current.Count - 1);
            }
        }
        //N-Queens Problem - Backtracking
        protected void NQueens()
        {
            int n = 4;
            List<IList<string>> result = new List<IList<string>>();
            char[][] board = new char[n][];
            for (int i = 0; i < n; i++)
                board[i] = new string('.', n).ToCharArray();
            NQueensHelper(board, 0, result);
            lblNQueens.Text = "N-Queens Solutions:\n" + string.Join("\n\n", result.Select(sol => string.Join("\n", sol)));
        }
        private void NQueensHelper(char[][] board, int row, List<IList<string>> result)
        {
            if (row == board.Length)
            {
                result.Add(board.Select(r => new string(r)).ToList());
                return;
            }
            for (int col = 0; col < board.Length; col++)
            {
                if (IsSafe(board, row, col))
                {
                    board[row][col] = 'Q';
                    NQueensHelper(board, row + 1, result);
                    board[row][col] = '.';
                }
            }
        }
        private bool IsSafe(char[][] board, int row, int col)
        {
            for (int i = 0; i < row; i++)
                if (board[i][col] == 'Q') return false;
            for (int i = row, j = col; i >= 0 && j >= 0; i--, j--)
                if (board[i][j] == 'Q') return false;
            for (int i = row, j = col; i >= 0 && j < board.Length; i--, j++)
                if (board[i][j] == 'Q') return false;
            return true;
        }
        // Subsets - Backtracking
        protected void Subsets()
        {
            int[] nums = { 1, 2, 3 };
            List<IList<int>> result = new List<IList<int>>();
            SubsetsHelper(nums, 0, new List<int>(), result);
            lblSubsets.Text = "Subsets:\n" + string.Join("\n", result.Select(s => "[" + string.Join(", ", s) + "]"));
        }
        private void SubsetsHelper(int[] nums, int start, List<int> current, List<IList<int>> result)
        {
            result.Add(new List<int>(current));
            for (int i = start; i < nums.Length; i++)
            {
                current.Add(nums[i]);
                SubsetsHelper(nums, i + 1, current, result);
                current.RemoveAt(current.Count - 1);
            }
        }
        //Word Search - DFS + Backtracking
        protected void WordSearch()
        {
            char[][] board = new char[][]
            {
                new char[] { 'A', 'B', 'C', 'E' },
                new char[] { 'S', 'F', 'C', 'S' },
                new char[] { 'A', 'D', 'E', 'E' }
            };
            string word = "ABCCED";
            bool exists = WordSearchHelper(board, word);
            lblWordSearch.Text = exists ? "The word exists in the board" : "The word does not exist in the board";
        }
        private bool WordSearchHelper(char[][] board, string word)
        {
            int rows = board.Length;
            int cols = board[0].Length;
            bool[,] visited = new bool[rows, cols];
            for (int i = 0; i < rows; i++)
            {
                for (int j = 0; j < cols; j++)
                {
                    if (DFS(board, word, 0, i, j, visited))
                        return true;
                }
            }
            return false;
        }
        private bool DFS(char[][] board, string word, int index, int row, int col, bool[,] visited)
        {
            if (index == word.Length) return true;
            if (row < 0 || col < 0 || row >= board.Length || col >= board[0].Length) return false;
            if (visited[row, col] || board[row][col] != word[index]) return false;
            visited[row, col] = true;
            bool found = DFS(board, word, index + 1, row + 1, col, visited) ||
                         DFS(board, word, index + 1, row - 1, col, visited) ||
                         DFS(board, word, index + 1, row, col + 1, visited) ||
                         DFS(board, word, index + 1, row, col - 1, visited);
            visited[row, col] = false;
            return found;
        }
        //Sodoku Solver - Backtracking
        protected void SudokuSolver()
        {
            char[][] board = new char[][]
            {
                new char[] { '5', '3', '.', '.', '7', '.', '.', '.', '.' },
                new char[] { '6', '.', '.', '1', '9', '5', '.', '.', '.' },
                new char[] { '.', '9', '8', '.', '.', '.', '.', '6', '.' },
                new char[] { '8', '.', '.', '.', '6', '.', '.', '.', '3' },
                new char[] { '4', '.', '6', '8', '.', '3', '.', '.', '1' },
                new char[] { '7', '.', '.', '.', '2', '.', '.', '.', '6' },
                new char[] { '.', '6', '.', '.', '.', '.', '2', '8', '.' },
                new char[] { '.', '.', '.', '4', '1', '9', '.', '.', '5' },
                new char[] { '.', '.', '.', '.', '8', '.', '.', '7', '9' }
            };
            SudokuSolverHelper(board);
            lblSudokuSolver.Text = "Solved Sudoku Board:\n" + string.Join("\n", board.Select(r => string.Join(" ", r)));
        }
        private bool SudokuSolverHelper(char[][] board)
        {
            for (int row = 0; row < 9; row++)
            {
                for (int col = 0; col < 9; col++)
                {
                    if (board[row][col] == '.')
                    {
                        for (char num = '1'; num <= '9'; num++)
                        {
                            if (IsValid(board, row, col, num))
                            {
                                board[row][col] = num;
                                if (SudokuSolverHelper(board))
                                    return true;
                                board[row][col] = '.'; // backtrack
                            }
                        }
                        return false; // trigger backtracking
                    }
                }
            }
            return true; // solved
        }
        private bool IsValid(char[][] board, int row, int col, char num)
        {
            for (int i = 0; i < 9; i++)
            {
                if (board[row][i] == num || board[i][col] == num ||
                    board[3 * (row / 3) + i / 3][3 * (col / 3) + i % 3] == num)
                    return false;
            }
            return true;
        }
        #endregion
        #region HEAPS & PRIORITY QUEUES
        //-------------------------------------------------------
        //Heaps & Priority Queues
        //-------------------------------------------------------
        //Kth Largest Element - QuickSelect O(n) avg / Heap O(n log k)
        protected void KthLargestElement()
        {
            int[] nums = { 3, 2, 1, 5, 6, 4 };
            int k = 2;
            int kthLargest = KthLargestHelper(nums, k);
            lblKthLargestElement.Text = k + "th largest element is: " + kthLargest;
        }
        private int KthLargestHelper(int[] nums, int k)
        {
            Array.Sort(nums);
            return nums[nums.Length - k];
        }
        //Top K Frequent Elements - Heap/Bucket sort
        protected void TopKFrequentElements()
        {
            int[] nums = { 1, 1, 1, 2, 2, 3 };
            int k = 2;
            int[] topK = TopKFrequentHelper(nums, k);
            lblTopKFrequentElements.Text = "Top " + k + " frequent elements: " + string.Join(", ", topK);
        }
        private int[] TopKFrequentHelper(int[] nums, int k)
        {
            Dictionary<int, int> frequencyMap = new Dictionary<int, int>();
            foreach (var num in nums)
            {
                if (frequencyMap.ContainsKey(num))
                    frequencyMap[num]++;
                else
                    frequencyMap[num] = 1;
            }
            return frequencyMap.OrderByDescending(x => x.Value).Take(k).Select(x => x.Key).ToArray();
        }
        //Find Median from Data Stream - Two heaps
        private SortedSet<int> lowers = new SortedSet<int>();
        private SortedSet<int> highers = new SortedSet<int>();
        private int count = 0;
        protected void FindMedianFromDataStream()
        {
            int[] nums = { 5, 15, 1, 3 };
            foreach (var num in nums)
            {
                AddNum(num);
                double median = FindMedian();
                lblFindMedianFromDataStream.Text += "Added " + num + ", current median: " + median + "\n";
            }
        }
        private void AddNum(int num)
        {
            if (lowers.Count == 0 || num < lowers.Max)
                lowers.Add(num);
            else
                highers.Add(num);
            BalanceHeaps();
            count++;
        }
        private void BalanceHeaps()
        {
            if (lowers.Count > highers.Count + 1)
            {
                highers.Add(lowers.Max);
                lowers.Remove(lowers.Max);
            }
            else if (highers.Count > lowers.Count)
            {
                lowers.Add(highers.Min);
                highers.Remove(highers.Min);
            }
        }
        private double FindMedian()
        {
            if (lowers.Count > highers.Count)
                return lowers.Max;
            return (lowers.Max + highers.Min) / 2.0;
        }
        #endregion
        #region SORTING & SEARCHING
        //-------------------------------------------------------
        //SORTING & SEARCHING
        //-------------------------------------------------------
        // Bubble Sort Algorithm
        protected void BubbleSort()
        {
            int[] numbers = { 64, 34, 25, 12, 22, 11, 90 };
            int n = numbers.Length;
            for (int i = 0; i < n - 1; i++)
            {
                for (int j = 0; j < n - i - 1; j++)
                {
                    if (numbers[j] > numbers[j + 1])
                    {
                        // swap temp and arr[i]
                        int temp = numbers[j];
                        numbers[j] = numbers[j + 1];
                        numbers[j + 1] = temp;
                    }
                }
            }
            lblBubbleSort.Text = "Sorted array: " + string.Join(", ", numbers);
        }
        // Factorial Algorithm
        protected void Factorial()
        {
            int number = 5;
            long result = FactorialHelper(number);
            lblFactorial.Text = "Factorial of " + number + " is " + result;
        }
        private long FactorialHelper(int n)
        {
            if (n <= 1)
                return 1;
            return n * FactorialHelper(n - 1);
        }
        //quick sort algorithm
        protected void QuickSort()
        {
            int[] numbers = { 10, 7, 8, 9, 1, 5 };
            QuickSortHelper(numbers, 0, numbers.Length - 1);
            lblQuickSort.Text = "Sorted array: " + string.Join(", ", numbers);
        }
        private void QuickSortHelper(int[] arr, int low, int high)
        {
            if (low < high)
            {
                int pi = Partition(arr, low, high);
                QuickSortHelper(arr, low, pi - 1);
                QuickSortHelper(arr, pi + 1, high);
            }
        }
        private int Partition(int[] arr, int low, int high)
        {
            int pivot = arr[high];
            int i = (low - 1);
            for (int j = low; j < high; j++)
            {
                if (arr[j] < pivot)
                {
                    i++;
                    int temp = arr[i];
                    arr[i] = arr[j];
                    arr[j] = temp;
                }
            }
            int temp1 = arr[i + 1];
            arr[i + 1] = arr[high];
            arr[high] = temp1;
            return i + 1;
        }
        // Dijkstra's Algorithm for shortest path
        protected void DijkstrasAlgorithm()
        {
            int V = 9;
            int[,] graph = new int[,] {
                { 0, 4, 0, 0, 0, 0, 0, 8, 0 },
                { 4, 0, 8, 0, 0, 0, 0, 11, 0 },
                { 0, 8, 0, 7, 0, 4, 0, 0, 2 },
                { 0, 0, 7, 0, 9, 14, 0, 0, 0 },
                { 0, 0, 0, 9, 0, 10, 0, 0, 0 },
                { 0, 0, 4, 14, 10, 0, 2, 0, 0 },
                { 0, 0, 0, 0, 0, 2, 0, 1, 6 },
                { 8, 11, 0, 0, 0, 0, 1, 0, 7 },
                { 0, 0, 2, 0, 0, 0, 6, 7, 0 }
            };
            int src = 0;
            int[] dist = DijkstraHelper(graph, src);
            lblDijkstrasAlgorithm.Text = "Vertex Distance from Source\n";
            for (int i = 0; i < V; i++)
                lblDijkstrasAlgorithm.Text += i + "\t\t" + dist[i] + "\n";
        }
        private int[] DijkstraHelper(int[,] graph, int src)
        {
            int V = graph.GetLength(0);
            int[] dist = new int[V];
            bool[] sptSet = new bool[V];
            for (int i = 0; i < V; i++)
            {
                dist[i] = int.MaxValue;
                sptSet[i] = false;
            }
            dist[src] = 0;
            for (int count = 0; count < V - 1; count++)
            {
                int u = MinDistance(dist, sptSet);
                sptSet[u] = true;
                for (int v = 0; v < V; v++)
                {
                    if (!sptSet[v] && graph[u, v] != 0 && dist[u] != int.MaxValue && dist[u] + graph[u, v] < dist[v])
                        dist[v] = dist[u] + graph[u, v];
                }
            }
            return dist;
        }
        private int MinDistance(int[] dist, bool[] sptSet)
        {
            int min = int.MaxValue, min_index = -1;
            for (int v = 0; v < dist.Length; v++)
            {
                if (sptSet[v] == false && dist[v] <= min)
                {
                    min = dist[v];
                    min_index = v;
                }
            }
            return min_index;
        }
        // Tower of Hanoi
        protected void TowerOfHanoi()
        {
            int n = 3; // Number of disks
            List<string> moves = new List<string>();
            TowerOfHanoiHelper(n, 'A', 'C', 'B', moves);
            lblTowerOfHanoi.Text = "Moves:\n" + string.Join("\n", moves);
        }
        private void TowerOfHanoiHelper(int n, char fromRod, char toRod, char auxRod, List<string> moves)
        {
            if (n == 1)
            {
                moves.Add("Move disk 1 from rod " + fromRod + " to rod " + toRod);
                return;
            }
            TowerOfHanoiHelper(n - 1, fromRod, auxRod, toRod, moves);
            moves.Add("Move disk " + n + " from rod " + fromRod + " to rod " + toRod);
            TowerOfHanoiHelper(n - 1, auxRod, toRod, fromRod, moves);
        }
        //bucket sort
        protected void BucketSort()
        {
            double[] arr = { 0.78, 0.17, 0.39, 0.26, 0.72, 0.94, 0.21, 0.55, 0.43, 0.88 };
            int n = arr.Length;
            List<double>[] buckets = new List<double>[n];
            for (int i = 0; i < n; i++)
                buckets[i] = new List<double>();
            for (int i = 0; i < n; i++)
            {
                int bucketIndex = (int)(arr[i] * n);
                if (bucketIndex == n) bucketIndex--;
                buckets[bucketIndex].Add(arr[i]);
            }
            for (int i = 0; i < n; i++)
                buckets[i].Sort();
            int index = 0;
            for (int i = 0; i < n; i++)
            {
                foreach (var value in buckets[i])
                {
                    arr[index++] = value;
                }
            }
            lblBucketSort.Text = "Sorted array: " + string.Join(", ", arr);
        }
        //Counting Sort - O(n + k)
        protected void CountingSort()
        {
            int[] arr = { 4, 2, 2, 8, 3, 3, 1 };
            int max = arr.Max();
            int min = arr.Min();
            int range = max - min + 1;
            int[] count = new int[range];
            int[] output = new int[arr.Length];
            for (int i = 0; i < arr.Length; i++)
                count[arr[i] - min]++;
            for (int i = 1; i < count.Length; i++)
                count[i] += count[i - 1];
            for (int i = arr.Length - 1; i >= 0; i--)
            {
                output[count[arr[i] - min] - 1] = arr[i];
                count[arr[i] - min]--;
            }
            lblCountingSort.Text = "Sorted array: " + string.Join(", ", output);
        }
        // merge sort algorithm (JOB APPLICATION)
        protected void MergeSort()
        {
            int[] numbers = { 38, 27, 43, 3, 9, 82, 10 };
            MergeSortHelper(numbers, 0, numbers.Length - 1);
            lblMergeSort.Text = "Sorted array: " + string.Join(", ", numbers);
        }
        private void MergeSortHelper(int[] arr, int left, int right)
        {
            if (left < right)
            {
                int mid = (left + right) / 2;
                MergeSortHelper(arr, left, mid);
                MergeSortHelper(arr, mid + 1, right);
                Merge(arr, left, mid, right);
            }
        }
        private void Merge(int[] arr, int left, int mid, int right)
        {
            int n1 = mid - left + 1;
            int n2 = right - mid;
            int[] L = new int[n1];
            int[] R = new int[n2];
            for (int i = 0; i < n1; i++)
                L[i] = arr[left + i];
            for (int j = 0; j < n2; j++)
                R[j] = arr[mid + 1 + j];
            int k = left;
            int iIndex = 0, jIndex = 0;
            while (iIndex < n1 && jIndex < n2)
            {
                if (L[iIndex] <= R[jIndex])
                {
                    arr[k] = L[iIndex];
                    iIndex++;
                }
                else
                {
                    arr[k] = R[jIndex];
                    jIndex++;
                }
                k++;
            }
            while (iIndex < n1)
            {
                arr[k] = L[iIndex];
                iIndex++;
                k++;
            }
            while (jIndex < n2)
            {
                arr[k] = R[jIndex];
                jIndex++;
                k++;
            }
        }
        #endregion
        #region BIT MANIPULATION
        //-------------------------------------------------------
        //BIT MANUIPULATION
        //-------------------------------------------------------
        //Single Number - XOR
        protected void SingleNumber()
        {
            int[] nums = { 4, 1, 2, 1, 2 };
            int single = SingleNumberHelper(nums);
            lblSingleNumber.Text = "The single number is: " + single;
        }
        private int SingleNumberHelper(int[] nums)
        {
            int result = 0;
            foreach (var num in nums)
            {
                result ^= num;
            }
            return result;
        }
        //Number of 1 Bits - Hamming Weight
        protected void HammingWeight()
        {
            uint n = 11; // Binary representation: 1011
            int count = HammingWeightHelper(n);
            lblHammingWeight.Text = "Number of 1 bits: " + count;
        }
        private int HammingWeightHelper(uint n)
        {
            int count = 0;
            while (n != 0)
            {
                count += (int)(n & 1);
                n >>= 1;
            }
            return count;
        }
        //Power of Two - n & (n-1)
        protected void PowerOfTwo()
        {
            int n = 16;
            bool isPower = PowerOfTwoHelper(n);
            lblPowerOfTwo.Text = n + (isPower ? " is a power of two." : " is not a power of two.");
        }
        private bool PowerOfTwoHelper(int n)
        {
            if (n <= 0) return false;
            return (n & (n - 1)) == 0;
        }
        //Reverse Bits
        protected void ReverseBits()
        {
            uint n = 43261596; // Binary representation: 00000010100101000001111010011100
            uint reversed = ReverseBitsHelper(n);
            lblReverseBits.Text = "Reversed bits: " + reversed; // Expected: 964176192
        }
        private uint ReverseBitsHelper(uint n)
        {
            uint result = 0;
            for (int i = 0; i < 32; i++)
            {
                result <<= 1;
                result |= (n & 1);
                n >>= 1;
            }
            return result;
        }
        //Missing Number - XOR/Sum
        protected void MissingNumber()
        {
            int[] nums = { 3, 0, 1 };
            int missing = MissingNumberHelper(nums);
            lblMissingNumber.Text = "The missing number is: " + missing;
        }
        private int MissingNumberHelper(int[] nums)
        {
            int n = nums.Length;
            int expectedSum = n * (n + 1) / 2;
            int actualSum = nums.Sum();
            return expectedSum - actualSum;
        }
        #endregion
        #region GREEDY ALGORITHMS
        //-------------------------------------------------------
        //GREEDY ALGORITHMS
        //-------------------------------------------------------
        //Jump Game - Greedy
        protected void JumpGame()
        {
            int[] nums = { 2, 3, 1, 1, 4 };
            bool canJump = JumpGameHelper(nums);
            lblJumpGame.Text = canJump ? "Can reach the last index." : "Cannot reach the last index.";
        }
        private bool JumpGameHelper(int[] nums)
        {
            int maxReach = 0;
            for (int i = 0; i < nums.Length; i++)
            {
                if (i > maxReach) return false;
                maxReach = Math.Max(maxReach, i + nums[i]);
            }
            return true;
        }
        //Gas Station - Greedy
        protected void GasStation()
        {
            int[] gas = { 1, 2, 3, 4, 5 };
            int[] cost = { 3, 4, 5, 1, 2 };
            int start = GasStationHelper(gas, cost);
            lblGasStation.Text = start != -1 ? "Starting gas station index: " + start : "No valid starting gas station.";
        }
        private int GasStationHelper(int[] gas, int[] cost)
        {
            int totalTank = 0, currTank = 0, startingStation = 0;
            for (int i = 0; i < gas.Length; i++)
            {
                totalTank += gas[i] - cost[i];
                currTank += gas[i] - cost[i];
                if (currTank < 0)
                {
                    startingStation = i + 1;
                    currTank = 0;
                }
            }
            return totalTank >= 0 ? startingStation : -1;
        }
        //Candy - Greedy
        protected void Candy()
        {
            int[] ratings = { 1, 0, 2 };
            int candies = CandyHelper(ratings);
            lblCandy.Text = "Minimum candies needed: " + candies;
        }
        private int CandyHelper(int[] ratings)
        {
            int n = ratings.Length;
            int[] candies = new int[n];
            for (int i = 0; i < n; i++)
                candies[i] = 1;
            for (int i = 1; i < n; i++)
            {
                if (ratings[i] > ratings[i - 1])
                    candies[i] = candies[i - 1] + 1;
            }
            for (int i = n - 2; i >= 0; i--)
            {
                if (ratings[i] > ratings[i + 1])
                    candies[i] = Math.Max(candies[i], candies[i + 1] + 1);
            }
            return candies.Sum();
        }
        //Meeting Rooms II - Intervals + heap
        protected void MeetingRoomsII()
        {
            int[][] intervals = new int[][]
            {
                new int[] {0, 30},
                new int[] {5, 10},
                new int[] {15, 20}
            };
            int rooms = MeetingRoomsIIHelper(intervals);
            lblMeetingRoomsII.Text = "Minimum number of meeting rooms required: " + rooms;
        }
        private int MeetingRoomsIIHelper(int[][] intervals)
        {
            if (intervals.Length == 0) return 0;
            Array.Sort(intervals, (a, b) => a[0].CompareTo(b[0]));
            List<int> endTimes = new List<int>();
            endTimes.Add(intervals[0][1]);
            for (int i = 1; i < intervals.Length; i++)
            {
                if (intervals[i][0] >= endTimes.Min())
                {
                    endTimes.Remove(endTimes.Min());
                }
                endTimes.Add(intervals[i][1]);
            }
            return endTimes.Count;
        }
        //Task Scheduler - Greedy + heap
        protected void TaskScheduler()
        {
            char[] tasks = { 'A', 'A', 'A', 'B', 'B', 'B' };
            int n = 2;
            int intervals = TaskSchedulerHelper(tasks, n);
            lblTaskScheduler.Text = "Minimum intervals needed: " + intervals;
        }
        private int TaskSchedulerHelper(char[] tasks, int n)
        {
            Dictionary<char, int> taskCounts = new Dictionary<char, int>();
            foreach (var task in tasks)
            {
                if (taskCounts.ContainsKey(task))
                    taskCounts[task]++;
                else
                    taskCounts[task] = 1;
            }
            int maxCount = taskCounts.Values.Max();
            int maxCountTasks = taskCounts.Values.Count(c => c == maxCount);
            int intervals = (maxCount - 1) * (n + 1) + maxCountTasks;
            return Math.Max(intervals, tasks.Length);
        }

        #endregion
        #region TRIE
        //-------------------------------------------------------
        //TRIE
        //-------------------------------------------------------
        //Implement Trie - Insert/search/prefix
        protected void ImplementTrie()
        {
            Trie trie = new Trie();
            trie.Insert("apple");
            bool search1 = trie.Search("apple");   // returns true
            bool search2 = trie.Search("app");     // returns false
            bool startsWith1 = trie.StartsWith("app"); // returns true
            trie.Insert("app");
            bool search3 = trie.Search("app");     // returns true
            lblImplementTrie.Text = $"Search 'apple': {search1}\nSearch 'app': {search2}\nStarts with 'app': {startsWith1}\nSearch 'app' after insert: {search3}";
        }
        public class TrieNode
        {
            public Dictionary<char, TrieNode> children = new Dictionary<char, TrieNode>();
            public bool isEndOfWord = false;
        }
        public class Trie
        {
            private TrieNode root;
            public Trie()
            {
                root = new TrieNode();
            }
            public void Insert(string word)
            {
                TrieNode node = root;
                foreach (char ch in word)
                {
                    if (!node.children.ContainsKey(ch))
                        node.children[ch] = new TrieNode();
                    node = node.children[ch];
                }
                node.isEndOfWord = true;
            }
            public bool Search(string word)
            {
                TrieNode node = root;
                foreach (char ch in word)
                {
                    if (!node.children.ContainsKey(ch))
                        return false;
                    node = node.children[ch];
                }
                return node.isEndOfWord;
            }
            public bool StartsWith(string prefix)
            {
                TrieNode node = root;
                foreach (char ch in prefix)
                {
                    if (!node.children.ContainsKey(ch))
                        return false;
                    node = node.children[ch];
                }
                return true;
            }
        }
        //Word Search II - Trie + DFS
        protected void WordSearchII()
        {
            char[][] board = new char[][]
            {
                new char[] { 'o', 'a', 'a', 'n' },
                new char[] { 'e', 't', 'a', 'e' },
                new char[] { 'i', 'h', 'k', 'r' },
                new char[] { 'i', 'f', 'l', 'v' }
            };
            string[] words = { "oath", "pea", "eat", "rain" };
            List<string> foundWords = WordSearchIIHelper(board, words);
            lblWordSearchII.Text = "Found words: " + string.Join(", ", foundWords);
        }
        private List<string> WordSearchIIHelper(char[][] board, string[] words)
        {
            Trie trie = new Trie();
            foreach (var word in words)
                trie.Insert(word);
            HashSet<string> result = new HashSet<string>();
            int rows = board.Length;
            int cols = board[0].Length;
            bool[,] visited = new bool[rows, cols];
            for (int i = 0; i < rows; i++)
            {
                for (int j = 0; j < cols; j++)
                {
                    DFS(board, visited, "", i, j, trie, result);
                }
            }
            return result.ToList();
        }
        private void DFS(char[][] board, bool[,] visited, string current, int row, int col, Trie trie, HashSet<string> result)
        {
            if (row < 0 || col < 0 || row >= board.Length || col >= board[0].Length || visited[row, col])
                return;
            current += board[row][col];
            if (!trie.StartsWith(current))
                return;
            if (trie.Search(current))
                result.Add(current);
            visited[row, col] = true;
            DFS(board, visited, current, row + 1, col, trie, result);
            DFS(board, visited, current, row - 1, col, trie, result);
            DFS(board, visited, current, row, col + 1, trie, result);
            DFS(board, visited, current, row, col - 1, trie, result);
            visited[row, col] = false;
        }
        #endregion
        #region UNION FIND (Disjoint Set)
        //-------------------------------------------------------
        //UNION FIND (Disjoint Set)
        //-------------------------------------------------------
        //Number of Connected Component
        protected void NumberOfConnectedComponents()
        {
            int n = 5;
            int[][] edges = new int[][]
            {
                new int[] {0, 1},
                new int[] {1, 2},
                new int[] {3, 4}
            };
            int components = CountComponents(n, edges);
            lblNumberOfConnectedComponents.Text = "Number of connected components: " + components;
        }
        private int CountComponents(int n, int[][] edges)
        {
            int[] parent = new int[n];
            for (int i = 0; i < n; i++)
                parent[i] = i;
            foreach (var edge in edges)
            {
                Union(parent, edge[0], edge[1]);
            }
            HashSet<int> uniqueParents = new HashSet<int>();
            for (int i = 0; i < n; i++)
            {
                uniqueParents.Add(Find(parent, i));
            }
            return uniqueParents.Count;
        }
        private int Find(int[] parent, int i)
        {
            if (parent[i] != i)
                parent[i] = Find(parent, parent[i]);
            return parent[i];
        }
        private void Union(int[] parent, int x, int y)
        {
            int rootX = Find(parent, x);
            int rootY = Find(parent, y);
            if (rootX != rootY)
                parent[rootY] = rootX;
        }
        //Redundant Connection
        protected void RedundantConnection()
        {
            int[][] edges = new int[][]
            {
                new int[] {1, 2},
                new int[] {1, 3},
                new int[] {2, 3}
            };
            int[] redundant = FindRedundantConnection(edges);
            lblRedundantConnection.Text = "Redundant connection: [" + string.Join(", ", redundant) + "]";
        }
        private int[] FindRedundantConnection(int[][] edges)
        {
            int n = edges.Length;
            int[] parent = new int[n + 1];
            for (int i = 1; i <= n; i++)
                parent[i] = i;
            foreach (var edge in edges)
            {
                int u = edge[0], v = edge[1];
                if (Find(parent, u) == Find(parent, v))
                    return edge;
                Union(parent, u, v);
            }
            return new int[0];
        }
        //Accounts Merge
        protected void AccountsMerge()
        {
            List<IList<string>> accounts = new List<IList<string>>
            {
                new List<string> { "John", "brayan" },
                new List<string> { "John", "johnsmith", "john00", "john_newyork" },
                new List<string> { "Mary", "mary" },
                new List<string> { "John", "johnnybravo" }
                };
            IList<IList<string>> mergedAccounts = AccountsMergeHelper(accounts);
            lblAccountsMerge.Text = "Merged Accounts:\n";
            foreach (var account in mergedAccounts)
            {
                lblAccountsMerge.Text += string.Join(", ", account) + "\n";
            }
        }
        private IList<IList<string>> AccountsMergeHelper(IList<IList<string>> accounts)
        {
            Dictionary<string, int> emailToId = new Dictionary<string, int>();
            Dictionary<int, string> idToName = new Dictionary<int, string>();
            int id = 0;
            foreach (var account in accounts)
            {
                string name = account[0];
                for (int i = 1; i < account.Count; i++)
                {
                    string email = account[i];
                    if (!emailToId.ContainsKey(email))
                    {
                        emailToId[email] = id;
                        idToName[id] = name;
                        id++;
                    }
                }
            }
            int[] parent = new int[id];
            for (int i = 0; i < id; i++)
                parent[i] = i;
            foreach (var account in accounts)
            {
                int firstEmailId = emailToId[account[1]];
                for (int i = 2; i < account.Count; i++)
                {
                    Union(parent, firstEmailId, emailToId[account[i]]);
                }
            }
            Dictionary<int, List<string>> components = new Dictionary<int, List<string>>();
            foreach (var email in emailToId.Keys)
            {
                int rootId = Find(parent, emailToId[email]);
                if (!components.ContainsKey(rootId))
                    components[rootId] = new List<string>();
                components[rootId].Add(email);
            }
            IList<IList<string>> result = new List<IList<string>>();
            foreach (var comp in components)
            {
                comp.Value.Sort();
                List<string> mergedAccount = new List<string> { idToName[comp.Key] };
                mergedAccount.AddRange(comp.Value);
                result.Add(mergedAccount);
            }
            return result;
        }
        #endregion
        //Call all methods
        protected void AllAlgorithms()
        {
            TwoSum();
            ThreeSum();
            KadanesAlgorithm();
            SlidingWindow();
            LongestSubstringWithoutRepeatingCharacters();
            DutchNationalFlag();
            ProductOfArrayExceptSelf();
            TrappingRainWater();
            LongestPalindromicSubstring();
            ReverseLinkedListIterative();
            ReverseLinkedListRecursive();
            DetectCycleInLinkedList();
            LRUCacheDemo();
            FindMiddleNode();
            BinarySearch();
            PostorderTraversal();
            LevelOrderTraversal();
            LowestCommonAncestor();
            ValidateBST();
            SerializeDeserializeTree();
            PrimsAlgorithm();
            InorderTraversalTree();
            PreorderTraversal();
            BreadthFirstSearch();
            Fibonacci();
            EuclideansAlgorithm();
            ClimbingStairs();
            CoinChange();
            LongestCommonSubsequence();
            LongestIncreasingSubsequence();
            EditDistance();
            HouseRobber();
            Knapsack();
            WordBreak();
            DepthFirstSearch();
            LinearSearch();
            FindPeakElement();
            FindFirstAndLastPosition();
            Subsets();
            FindMinInRotatedSortedArray();
            Permutations();
            CombinationSum();
            WordSearch();
            //DFS & BFS
            WordLadder();
            NumberOfIslands();
            CloneGraph();
            CourseSchedule();
            //Backtracking
            NQueens();
            SudokuSolver();
            //Heaps & Priority Queues
            KthLargestElement();
            TopKFrequentElements();
            FindMedianFromDataStream();
            //Sorting & Searching
            BubbleSort();
            Factorial();
            QuickSort();
            DijkstrasAlgorithm();
            TowerOfHanoi();
            BucketSort();
            CountingSort();
            MergeSort();
            //Bit Manipulation
            SingleNumber();
            HammingWeight();
            PowerOfTwo();
            ReverseBits();
            MissingNumber();
            //Greedy Algorithms
            JumpGame();
            GasStation();
            Candy();
            MeetingRoomsII();
            TaskScheduler();
            //Trie
            ImplementTrie();
            WordSearchII();
            //Union Find (Disjoint Set)
            NumberOfConnectedComponents();
            RedundantConnection();
            AccountsMerge();
            PreorderTraversal();
        }
        //Show code in Interface
        #region ARRAYS AND STRINGS AND LINKED LISTS - Button Handlers 
        protected void btnToggleTwoSum_Click(object sender, EventArgs e)
        {
            pnlCodeTwoSum.Visible = !pnlCodeTwoSum.Visible;

            if (pnlCodeTwoSum.Visible)
            {
                btnToggleTwoSum.Text = "Hide Code";
                btnToggleTwoSum.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleTwoSum.Text = "Show Code";
                btnToggleTwoSum.CssClass = "toggle-code";
            }
        }
        protected void btnToggleThreeSum_Click(object sender, EventArgs e)
        {
            pnlCodeThreeSum.Visible = !pnlCodeThreeSum.Visible;

            if (pnlCodeThreeSum.Visible)
            {
                btnToggleThreeSum.Text = "Hide Code";
                btnToggleThreeSum.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleThreeSum.Text = "Show Code";
                btnToggleThreeSum.CssClass = "toggle-code";
            }
        }
        protected void btnToggleKadanes_Click(object sender, EventArgs e)
        {
            pnlCodeKadanes.Visible = !pnlCodeKadanes.Visible;

            if (pnlCodeKadanes.Visible)
            {
                btnToggleKadanes.Text = "Hide Code";
                btnToggleKadanes.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleKadanes.Text = "Show Code";
                btnToggleKadanes.CssClass = "toggle-code";
            }
        }
        protected void btnToggleSlidingWindow_Click(object sender, EventArgs e)
        {
            pnlCodeSlidingWindow.Visible = !pnlCodeSlidingWindow.Visible;

            if (pnlCodeSlidingWindow.Visible)
            {
                btnToggleSlidingWindow.Text = "Hide Code";
                btnToggleSlidingWindow.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleSlidingWindow.Text = "Show Code";
                btnToggleSlidingWindow.CssClass = "toggle-code";
            }
        }
        protected void btnToggleLongestSubstring_Click(object sender, EventArgs e)
        {
            pnlCodeLongestSubstring.Visible = !pnlCodeLongestSubstring.Visible;

            if (pnlCodeLongestSubstring.Visible)
            {
                btnToggleLongestSubstring.Text = "Hide Code";
                btnToggleLongestSubstring.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleLongestSubstring.Text = "Show Code";
                btnToggleLongestSubstring.CssClass = "toggle-code";
            }
        }
        protected void btnToggleDutchFlag_Click(object sender, EventArgs e)
        {
            pnlCodeDutchFlag.Visible = !pnlCodeDutchFlag.Visible;

            if (pnlCodeDutchFlag.Visible)
            {
                btnToggleDutchFlag.Text = "Hide Code";
                btnToggleDutchFlag.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleDutchFlag.Text = "Show Code";
                btnToggleDutchFlag.CssClass = "toggle-code";
            }
        }
        protected void btnToggleProductArray_Click(object sender, EventArgs e)
        {
            pnlCodeProductArray.Visible = !pnlCodeProductArray.Visible;

            if (pnlCodeProductArray.Visible)
            {
                btnToggleProductArray.Text = "Hide Code";
                btnToggleProductArray.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleProductArray.Text = "Show Code";
                btnToggleProductArray.CssClass = "toggle-code";
            }
        }
        protected void btnToggleTrappingWater_Click(object sender, EventArgs e)
        {
            pnlCodeTrappingWater.Visible = !pnlCodeTrappingWater.Visible;

            if (pnlCodeTrappingWater.Visible)
            {
                btnToggleTrappingWater.Text = "Hide Code";
                btnToggleTrappingWater.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleTrappingWater.Text = "Show Code";
                btnToggleTrappingWater.CssClass = "toggle-code";
            }
        }
        protected void btnToggleLongestPalindrome_Click(object sender, EventArgs e)
        {
            pnlCodeLongestPalindrome.Visible = !pnlCodeLongestPalindrome.Visible;

            if (pnlCodeLongestPalindrome.Visible)
            {
                btnToggleLongestPalindrome.Text = "Hide Code";
                btnToggleLongestPalindrome.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleLongestPalindrome.Text = "Show Code";
                btnToggleLongestPalindrome.CssClass = "toggle-code";
            }
        }
        protected void btnToggleReverseIterative_Click(object sender, EventArgs e)
        {
            pnlToggleReverseIterative.Visible = !pnlToggleReverseIterative.Visible;

            if (pnlToggleReverseIterative.Visible)
            {
                btnToggleReverseIterative.Text = "Hide Code";
                btnToggleReverseIterative.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleReverseIterative.Text = "Show Code";
                btnToggleReverseIterative.CssClass = "toggle-code";
            }
        }
        protected void btnToggleReverseRecursive_Click(object sender, EventArgs e)
        {
            pnlToggleReverseRecursive.Visible = !pnlToggleReverseRecursive.Visible;

            if (pnlToggleReverseRecursive.Visible)
            {
                btnToggleReverseRecursive.Text = "Hide Code";
                btnToggleReverseRecursive.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleReverseRecursive.Text = "Show Code";
                btnToggleReverseRecursive.CssClass = "toggle-code";
            }
        }
        protected void btnToggleDetectCycle_Click(object sender, EventArgs e)
        {
            pnlToggleDetectCycle.Visible = !pnlToggleDetectCycle.Visible;

            if (pnlToggleDetectCycle.Visible)
            {
                btnToggleDetectCycle.Text = "Hide Code";
                btnToggleDetectCycle.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleDetectCycle.Text = "Show Code";
                btnToggleDetectCycle.CssClass = "toggle-code";
            }
        }
        protected void btnToggleLRUCache_Click(object sender, EventArgs e)
        {
            pnlToggleLRUCache.Visible = !pnlToggleLRUCache.Visible;

            if (pnlToggleLRUCache.Visible)
            {
                btnToggleLRUCache.Text = "Hide Code";
                btnToggleLRUCache.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleLRUCache.Text = "Show Code";
                btnToggleLRUCache.CssClass = "toggle-code";
            }
        }
        protected void btnToggleFindMiddle_Click(object sender, EventArgs e)
        {
            pnlCodeToggleFindMiddle.Visible = !pnlCodeToggleFindMiddle.Visible;

            if (pnlCodeToggleFindMiddle.Visible)
            {
                btnToggleFindMiddle.Text = "Hide Code";
                btnToggleFindMiddle.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleFindMiddle.Text = "Show Code";
                btnToggleFindMiddle.CssClass = "toggle-code";
            }
        }
        #endregion
        #region TRESS AND GRAPHS - Button Handlers 
        protected void btnToggleBinarySearch_Click(object sender, EventArgs e)
        {
            pnlCodeBinarySearch.Visible = !pnlCodeBinarySearch.Visible;
            if (pnlCodeBinarySearch.Visible)
            {
                btnToggleBinarySearch.Text = "Hide Code";
                btnToggleBinarySearch.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleBinarySearch.Text = "Show Code";
                btnToggleBinarySearch.CssClass = "toggle-code";
            }
        }

        protected void btnToggleInorder_Click(object sender, EventArgs e)
        {
            pnlCodeInorder.Visible = !pnlCodeInorder.Visible;
            if (pnlCodeInorder.Visible)
            {
                btnToggleInorder.Text = "Hide Code";
                btnToggleInorder.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleInorder.Text = "Show Code";
                btnToggleInorder.CssClass = "toggle-code";
            }
        }

        protected void btnTogglePreorder_Click(object sender, EventArgs e)
        {
            pnlCodePreorder.Visible = !pnlCodePreorder.Visible;
            if (pnlCodePreorder.Visible)
            {
                btnTogglePreorder.Text = "Hide Code";
                btnTogglePreorder.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnTogglePreorder.Text = "Show Code";
                btnTogglePreorder.CssClass = "toggle-code";
            }
        }

        protected void btnTogglePostorder_Click(object sender, EventArgs e)
        {
            pnlCodePostorder.Visible = !pnlCodePostorder.Visible;
            if (pnlCodePostorder.Visible)
            {
                btnTogglePostorder.Text = "Hide Code";
                btnTogglePostorder.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnTogglePostorder.Text = "Show Code";
                btnTogglePostorder.CssClass = "toggle-code";
            }
        }

        protected void btnToggleLevelOrder_Click(object sender, EventArgs e)
        {
            pnlCodeLevelOrder.Visible = !pnlCodeLevelOrder.Visible;
            if (pnlCodeLevelOrder.Visible)
            {
                btnToggleLevelOrder.Text = "Hide Code";
                btnToggleLevelOrder.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleLevelOrder.Text = "Show Code";
                btnToggleLevelOrder.CssClass = "toggle-code";
            }
        }

        protected void btnToggleLCA_Click(object sender, EventArgs e)
        {
            pnlCodeLCA.Visible = !pnlCodeLCA.Visible;
            if (pnlCodeLCA.Visible)
            {
                btnToggleLCA.Text = "Hide Code";
                btnToggleLCA.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleLCA.Text = "Show Code";
                btnToggleLCA.CssClass = "toggle-code";
            }
        }
        protected void btnToggleValidateBST_Click(object sender, EventArgs e)
        {
            pnlCodeValidateBST.Visible = !pnlCodeValidateBST.Visible;
            if (pnlCodeValidateBST.Visible)
            {
                btnToggleValidateBST.Text = "Hide Code";
                btnToggleValidateBST.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleValidateBST.Text = "Show Code";
                btnToggleValidateBST.CssClass = "toggle-code";
            }
        }

        protected void btnToggleSerialize_Click(object sender, EventArgs e)
        {
            pnlCodeSerialize.Visible = !pnlCodeSerialize.Visible;
            if (pnlCodeSerialize.Visible)
            {
                btnToggleSerialize.Text = "Hide Code";
                btnToggleSerialize.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleSerialize.Text = "Show Code";
                btnToggleSerialize.CssClass = "toggle-code";
            }
        }

        protected void btnToggleIslands_Click(object sender, EventArgs e)
        {
            pnlCodeIslands.Visible = !pnlCodeIslands.Visible;
            if (pnlCodeIslands.Visible)
            {
                btnToggleIslands.Text = "Hide Code";
                btnToggleIslands.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleIslands.Text = "Show Code";
                btnToggleIslands.CssClass = "toggle-code";
            }
        }

        protected void btnToggleWordLadder_Click(object sender, EventArgs e)
        {
            pnlCodeWordLadder.Visible = !pnlCodeWordLadder.Visible;
            if (pnlCodeWordLadder.Visible)
            {
                btnToggleWordLadder.Text = "Hide Code";
                btnToggleWordLadder.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleWordLadder.Text = "Show Code";
                btnToggleWordLadder.CssClass = "toggle-code";
            }
        }

        protected void btnToggleCourseSchedule_Click(object sender, EventArgs e)
        {
            pnlCodeCourseSchedule.Visible = !pnlCodeCourseSchedule.Visible;
            if (pnlCodeCourseSchedule.Visible)
            {
                btnToggleCourseSchedule.Text = "Hide Code";
                btnToggleCourseSchedule.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleCourseSchedule.Text = "Show Code";
                btnToggleCourseSchedule.CssClass = "toggle-code";
            }
        }

        protected void btnToggleCloneGraph_Click(object sender, EventArgs e)
        {
            pnlCodeCloneGraph.Visible = !pnlCodeCloneGraph.Visible;
            if (pnlCodeCloneGraph.Visible)
            {
                btnToggleCloneGraph.Text = "Hide Code";
                btnToggleCloneGraph.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleCloneGraph.Text = "Show Code";
                btnToggleCloneGraph.CssClass = "toggle-code";
            }
        }

        protected void btnTogglePrims_Click(object sender, EventArgs e)
        {
            pnlCodePrims.Visible = !pnlCodePrims.Visible;
            if (pnlCodePrims.Visible)
            {
                btnTogglePrims.Text = "Hide Code";
                btnTogglePrims.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnTogglePrims.Text = "Show Code";
                btnTogglePrims.CssClass = "toggle-code";
            }
        }

        protected void btnToggleBFS_Click(object sender, EventArgs e)
        {
            pnlCodeBFS.Visible = !pnlCodeBFS.Visible;
            if (pnlCodeBFS.Visible)
            {
                btnToggleBFS.Text = "Hide Code";
                btnToggleBFS.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleBFS.Text = "Show Code";
                btnToggleBFS.CssClass = "toggle-code";
            }
        }
        #endregion
        #region DYNAMIC PROGRAMMING - Button Handlers
        protected void btnToggleFibonacci_Click(object sender, EventArgs e)
        {
            pnlCodeFibonacci.Visible = !pnlCodeFibonacci.Visible;
            if (pnlCodeFibonacci.Visible)
            {
                btnToggleFibonacci.Text = "Hide Code";
                btnToggleFibonacci.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleFibonacci.Text = "Show Code";
                btnToggleFibonacci.CssClass = "toggle-code";
            }
        }

        protected void btnToggleGCD_Click(object sender, EventArgs e)
        {
            pnlCodeGCD.Visible = !pnlCodeGCD.Visible;
            if (pnlCodeGCD.Visible)
            {
                btnToggleGCD.Text = "Hide Code";
                btnToggleGCD.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleGCD.Text = "Show Code";
                btnToggleGCD.CssClass = "toggle-code";
            }
        }

        protected void btnToggleClimbingStairs_Click(object sender, EventArgs e)
        {
            pnlCodeClimbingStairs.Visible = !pnlCodeClimbingStairs.Visible;
            if (pnlCodeClimbingStairs.Visible)
            {
                btnToggleClimbingStairs.Text = "Hide Code";
                btnToggleClimbingStairs.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleClimbingStairs.Text = "Show Code";
                btnToggleClimbingStairs.CssClass = "toggle-code";
            }
        }

        protected void btnToggleCoinChange_Click(object sender, EventArgs e)
        {
            pnlCodeCoinChange.Visible = !pnlCodeCoinChange.Visible;
            if (pnlCodeCoinChange.Visible)
            {
                btnToggleCoinChange.Text = "Hide Code";
                btnToggleCoinChange.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleCoinChange.Text = "Show Code";
                btnToggleCoinChange.CssClass = "toggle-code";
            }
        }

        protected void btnToggleLCS_Click(object sender, EventArgs e)
        {
            pnlCodeLCS.Visible = !pnlCodeLCS.Visible;
            if (pnlCodeLCS.Visible)
            {
                btnToggleLCS.Text = "Hide Code";
                btnToggleLCS.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleLCS.Text = "Show Code";
                btnToggleLCS.CssClass = "toggle-code";
            }
        }

        protected void btnToggleLIS_Click(object sender, EventArgs e)
        {
            pnlCodeLIS.Visible = !pnlCodeLIS.Visible;
            if (pnlCodeLIS.Visible)
            {
                btnToggleLIS.Text = "Hide Code";
                btnToggleLIS.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleLIS.Text = "Show Code";
                btnToggleLIS.CssClass = "toggle-code";
            }
        }

        protected void btnToggleEditDistance_Click(object sender, EventArgs e)
        {
            pnlCodeEditDistance.Visible = !pnlCodeEditDistance.Visible;
            if (pnlCodeEditDistance.Visible)
            {
                btnToggleEditDistance.Text = "Hide Code";
                btnToggleEditDistance.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleEditDistance.Text = "Show Code";
                btnToggleEditDistance.CssClass = "toggle-code";
            }
        }

        protected void btnToggleHouseRobber_Click(object sender, EventArgs e)
        {
            pnlCodeHouseRobber.Visible = !pnlCodeHouseRobber.Visible;
            if (pnlCodeHouseRobber.Visible)
            {
                btnToggleHouseRobber.Text = "Hide Code";
                btnToggleHouseRobber.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleHouseRobber.Text = "Show Code";
                btnToggleHouseRobber.CssClass = "toggle-code";
            }
        }

        protected void btnToggleKnapsack_Click(object sender, EventArgs e)
        {
            pnlCodeKnapsack.Visible = !pnlCodeKnapsack.Visible;
            if (pnlCodeKnapsack.Visible)
            {
                btnToggleKnapsack.Text = "Hide Code";
                btnToggleKnapsack.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleKnapsack.Text = "Show Code";
                btnToggleKnapsack.CssClass = "toggle-code";
            }
        }

        protected void btnToggleWordBreak_Click(object sender, EventArgs e)
        {
            pnlCodeWordBreak.Visible = !pnlCodeWordBreak.Visible;
            if (pnlCodeWordBreak.Visible)
            {
                btnToggleWordBreak.Text = "Hide Code";
                btnToggleWordBreak.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleWordBreak.Text = "Show Code";
                btnToggleWordBreak.CssClass = "toggle-code";
            }
        }
        #endregion
        #region BINARY SEARCH - Button Handlers
        protected void btnToggleDFS_Click(object sender, EventArgs e)
        {
            pnlCodeDFS.Visible = !pnlCodeDFS.Visible;
            if (pnlCodeDFS.Visible)
            {
                btnToggleDFS.Text = "Hide Code";
                btnToggleDFS.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleDFS.Text = "Show Code";
                btnToggleDFS.CssClass = "toggle-code";
            }
        }

        protected void btnToggleLinearSearch_Click(object sender, EventArgs e)
        {
            pnlCodeLinearSearch.Visible = !pnlCodeLinearSearch.Visible;
            if (pnlCodeLinearSearch.Visible)
            {
                btnToggleLinearSearch.Text = "Hide Code";
                btnToggleLinearSearch.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleLinearSearch.Text = "Show Code";
                btnToggleLinearSearch.CssClass = "toggle-code";
            }
        }


        protected void btnToggleFindMinRotated_Click(object sender, EventArgs e)
        {
            pnlCodeFindMinRotated.Visible = !pnlCodeFindMinRotated.Visible;
            if (pnlCodeFindMinRotated.Visible)
            {
                btnToggleFindMinRotated.Text = "Hide Code";
                btnToggleFindMinRotated.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleFindMinRotated.Text = "Show Code";
                btnToggleFindMinRotated.CssClass = "toggle-code";
            }
        }

        protected void btnToggleFindPeak_Click(object sender, EventArgs e)
        {
            pnlCodeFindPeak.Visible = !pnlCodeFindPeak.Visible;
            if (pnlCodeFindPeak.Visible)
            {
                btnToggleFindPeak.Text = "Hide Code";
                btnToggleFindPeak.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleFindPeak.Text = "Show Code";
                btnToggleFindPeak.CssClass = "toggle-code";
            }
        }

        protected void btnToggleFindFirstLast_Click(object sender, EventArgs e)
        {
            pnlCodeFindFirstLast.Visible = !pnlCodeFindFirstLast.Visible;
            if (pnlCodeFindFirstLast.Visible)
            {
                btnToggleFindFirstLast.Text = "Hide Code";
                btnToggleFindFirstLast.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleFindFirstLast.Text = "Show Code";
                btnToggleFindFirstLast.CssClass = "toggle-code";
            }
        }
        #endregion
        #region BACKTRACKING - Button Handlers
        protected void btnTogglePermutations_Click(object sender, EventArgs e)
        {
            pnlCodePermutations.Visible = !pnlCodePermutations.Visible;
            if (pnlCodePermutations.Visible)
            {
                btnTogglePermutations.Text = "Hide Code";
                btnTogglePermutations.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnTogglePermutations.Text = "Show Code";
                btnTogglePermutations.CssClass = "toggle-code";
            }
        }

        protected void btnToggleCombinationSum_Click(object sender, EventArgs e)
        {
            pnlCodeCombinationSum.Visible = !pnlCodeCombinationSum.Visible;
            if (pnlCodeCombinationSum.Visible)
            {
                btnToggleCombinationSum.Text = "Hide Code";
                btnToggleCombinationSum.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleCombinationSum.Text = "Show Code";
                btnToggleCombinationSum.CssClass = "toggle-code";
            }
        }

        protected void btnToggleNQueens_Click(object sender, EventArgs e)
        {
            pnlCodeNQueens.Visible = !pnlCodeNQueens.Visible;
            if (pnlCodeNQueens.Visible)
            {
                btnToggleNQueens.Text = "Hide Code";
                btnToggleNQueens.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleNQueens.Text = "Show Code";
                btnToggleNQueens.CssClass = "toggle-code";
            }
        }

        protected void btnToggleSubsets_Click(object sender, EventArgs e)
        {
            pnlCodeSubsets.Visible = !pnlCodeSubsets.Visible;
            if (pnlCodeSubsets.Visible)
            {
                btnToggleSubsets.Text = "Hide Code";
                btnToggleSubsets.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleSubsets.Text = "Show Code";
                btnToggleSubsets.CssClass = "toggle-code";
            }
        }

        protected void btnToggleWordSearch_Click(object sender, EventArgs e)
        {
            pnlCodeWordSearch.Visible = !pnlCodeWordSearch.Visible;
            if (pnlCodeWordSearch.Visible)
            {
                btnToggleWordSearch.Text = "Hide Code";
                btnToggleWordSearch.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleWordSearch.Text = "Show Code";
                btnToggleWordSearch.CssClass = "toggle-code";
            }
        }

        protected void btnToggleSudoku_Click(object sender, EventArgs e)
        {
            pnlCodeSudoku.Visible = !pnlCodeSudoku.Visible;
            if (pnlCodeSudoku.Visible)
            {
                btnToggleSudoku.Text = "Hide Code";
                btnToggleSudoku.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleSudoku.Text = "Show Code";
                btnToggleSudoku.CssClass = "toggle-code";
            }
        }
        #endregion
        #region HEAPS & PRIORITY QUEUES - Button Handlers
        protected void btnToggleKthLargest_Click(object sender, EventArgs e)
        {
            pnlCodeKthLargest.Visible = !pnlCodeKthLargest.Visible;
            if (pnlCodeKthLargest.Visible)
            {
                btnToggleKthLargest.Text = "Hide Code";
                btnToggleKthLargest.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleKthLargest.Text = "Show Code";
                btnToggleKthLargest.CssClass = "toggle-code";
            }
        }

        protected void btnToggleTopKFrequent_Click(object sender, EventArgs e)
        {
            pnlCodeTopKFrequent.Visible = !pnlCodeTopKFrequent.Visible;
            if (pnlCodeTopKFrequent.Visible)
            {
                btnToggleTopKFrequent.Text = "Hide Code";
                btnToggleTopKFrequent.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleTopKFrequent.Text = "Show Code";
                btnToggleTopKFrequent.CssClass = "toggle-code";
            }
        }

        protected void btnToggleMedianStream_Click(object sender, EventArgs e)
        {
            pnlCodeMedianStream.Visible = !pnlCodeMedianStream.Visible;
            if (pnlCodeMedianStream.Visible)
            {
                btnToggleMedianStream.Text = "Hide Code";
                btnToggleMedianStream.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleMedianStream.Text = "Show Code";
                btnToggleMedianStream.CssClass = "toggle-code";
            }
        }
        #endregion
        #region SORTING & SEARCHING - Button Handlers
        protected void btnToggleBubbleSort_Click(object sender, EventArgs e)
        {
            pnlCodeBubbleSort.Visible = !pnlCodeBubbleSort.Visible;
            if (pnlCodeBubbleSort.Visible)
            {
                btnToggleBubbleSort.Text = "Hide Code";
                btnToggleBubbleSort.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleBubbleSort.Text = "Show Code";
                btnToggleBubbleSort.CssClass = "toggle-code";
            }
        }

        protected void btnToggleFactorial_Click(object sender, EventArgs e)
        {
            pnlCodeFactorial.Visible = !pnlCodeFactorial.Visible;
            if (pnlCodeFactorial.Visible)
            {
                btnToggleFactorial.Text = "Hide Code";
                btnToggleFactorial.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleFactorial.Text = "Show Code";
                btnToggleFactorial.CssClass = "toggle-code";
            }
        }

        protected void btnToggleQuickSort_Click(object sender, EventArgs e)
        {
            pnlCodeQuickSort.Visible = !pnlCodeQuickSort.Visible;
            if (pnlCodeQuickSort.Visible)
            {
                btnToggleQuickSort.Text = "Hide Code";
                btnToggleQuickSort.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleQuickSort.Text = "Show Code";
                btnToggleQuickSort.CssClass = "toggle-code";
            }
        }

        protected void btnToggleDijkstra_Click(object sender, EventArgs e)
        {
            pnlCodeDijkstra.Visible = !pnlCodeDijkstra.Visible;
            if (pnlCodeDijkstra.Visible)
            {
                btnToggleDijkstra.Text = "Hide Code";
                btnToggleDijkstra.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleDijkstra.Text = "Show Code";
                btnToggleDijkstra.CssClass = "toggle-code";
            }
        }

        protected void btnToggleTowerHanoi_Click(object sender, EventArgs e)
        {
            pnlCodeTowerHanoi.Visible = !pnlCodeTowerHanoi.Visible;
            if (pnlCodeTowerHanoi.Visible)
            {
                btnToggleTowerHanoi.Text = "Hide Code";
                btnToggleTowerHanoi.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleTowerHanoi.Text = "Show Code";
                btnToggleTowerHanoi.CssClass = "toggle-code";
            }
        }

        protected void btnToggleBucketSort_Click(object sender, EventArgs e)
        {
            pnlCodeBucketSort.Visible = !pnlCodeBucketSort.Visible;
            if (pnlCodeBucketSort.Visible)
            {
                btnToggleBucketSort.Text = "Hide Code";
                btnToggleBucketSort.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleBucketSort.Text = "Show Code";
                btnToggleBucketSort.CssClass = "toggle-code";
            }
        }

        protected void btnToggleCountingSort_Click(object sender, EventArgs e)
        {
            pnlCodeCountingSort.Visible = !pnlCodeCountingSort.Visible;
            if (pnlCodeCountingSort.Visible)
            {
                btnToggleCountingSort.Text = "Hide Code";
                btnToggleCountingSort.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleCountingSort.Text = "Show Code";
                btnToggleCountingSort.CssClass = "toggle-code";
            }
        }
        #endregion
        #region BIT MANIPULATION - Button Handlers
        protected void btnToggleSingleNumber_Click(object sender, EventArgs e)
        {
            pnlCodeSingleNumber.Visible = !pnlCodeSingleNumber.Visible;
            if (pnlCodeSingleNumber.Visible)
            {
                btnToggleSingleNumber.Text = "Hide Code";
                btnToggleSingleNumber.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleSingleNumber.Text = "Show Code";
                btnToggleSingleNumber.CssClass = "toggle-code";
            }
        }

        protected void btnToggleHammingWeight_Click(object sender, EventArgs e)
        {
            pnlCodeHammingWeight.Visible = !pnlCodeHammingWeight.Visible;
            if (pnlCodeHammingWeight.Visible)
            {
                btnToggleHammingWeight.Text = "Hide Code";
                btnToggleHammingWeight.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleHammingWeight.Text = "Show Code";
                btnToggleHammingWeight.CssClass = "toggle-code";
            }
        }

        protected void btnTogglePowerOfTwo_Click(object sender, EventArgs e)
        {
            pnlCodePowerOfTwo.Visible = !pnlCodePowerOfTwo.Visible;
            if (pnlCodePowerOfTwo.Visible)
            {
                btnTogglePowerOfTwo.Text = "Hide Code";
                btnTogglePowerOfTwo.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnTogglePowerOfTwo.Text = "Show Code";
                btnTogglePowerOfTwo.CssClass = "toggle-code";
            }
        }

        protected void btnToggleReverseBits_Click(object sender, EventArgs e)
        {
            pnlCodeReverseBits.Visible = !pnlCodeReverseBits.Visible;
            if (pnlCodeReverseBits.Visible)
            {
                btnToggleReverseBits.Text = "Hide Code";
                btnToggleReverseBits.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleReverseBits.Text = "Show Code";
                btnToggleReverseBits.CssClass = "toggle-code";
            }
        }

        protected void btnToggleMissingNumber_Click(object sender, EventArgs e)
        {
            pnlCodeMissingNumber.Visible = !pnlCodeMissingNumber.Visible;
            if (pnlCodeMissingNumber.Visible)
            {
                btnToggleMissingNumber.Text = "Hide Code";
                btnToggleMissingNumber.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleMissingNumber.Text = "Show Code";
                btnToggleMissingNumber.CssClass = "toggle-code";
            }
        }
        #endregion
        #region GREEDY ALGORITHMS - Button Handlers
        protected void btnToggleJumpGame_Click(object sender, EventArgs e)
        {
            pnlCodeJumpGame.Visible = !pnlCodeJumpGame.Visible;
            if (pnlCodeJumpGame.Visible)
            {
                btnToggleJumpGame.Text = "Hide Code";
                btnToggleJumpGame.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleJumpGame.Text = "Show Code";
                btnToggleJumpGame.CssClass = "toggle-code";
            }
        }

        protected void btnToggleGasStation_Click(object sender, EventArgs e)
        {
            pnlCodeGasStation.Visible = !pnlCodeGasStation.Visible;
            if (pnlCodeGasStation.Visible)
            {
                btnToggleGasStation.Text = "Hide Code";
                btnToggleGasStation.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleGasStation.Text = "Show Code";
                btnToggleGasStation.CssClass = "toggle-code";
            }
        }

        protected void btnToggleCandy_Click(object sender, EventArgs e)
        {
            pnlCodeCandy.Visible = !pnlCodeCandy.Visible;
            if (pnlCodeCandy.Visible)
            {
                btnToggleCandy.Text = "Hide Code";
                btnToggleCandy.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleCandy.Text = "Show Code";
                btnToggleCandy.CssClass = "toggle-code";
            }
        }

        protected void btnToggleMeetingRooms_Click(object sender, EventArgs e)
        {
            pnlCodeMeetingRooms.Visible = !pnlCodeMeetingRooms.Visible;
            if (pnlCodeMeetingRooms.Visible)
            {
                btnToggleMeetingRooms.Text = "Hide Code";
                btnToggleMeetingRooms.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleMeetingRooms.Text = "Show Code";
                btnToggleMeetingRooms.CssClass = "toggle-code";
            }
        }

        protected void btnToggleTaskScheduler_Click(object sender, EventArgs e)
        {
            pnlCodeTaskScheduler.Visible = !pnlCodeTaskScheduler.Visible;
            if (pnlCodeTaskScheduler.Visible)
            {
                btnToggleTaskScheduler.Text = "Hide Code";
                btnToggleTaskScheduler.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleTaskScheduler.Text = "Show Code";
                btnToggleTaskScheduler.CssClass = "toggle-code";
            }
        }
        #endregion
        #region TRIE - Button Handlers
        protected void btnToggleImplementTrie_Click(object sender, EventArgs e)
        {
            pnlCodeImplementTrie.Visible = !pnlCodeImplementTrie.Visible;
            if (pnlCodeImplementTrie.Visible)
            {
                btnToggleImplementTrie.Text = "Hide Code";
                btnToggleImplementTrie.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleImplementTrie.Text = "Show Code";
                btnToggleImplementTrie.CssClass = "toggle-code";
            }
        }

        protected void btnToggleWordSearchII_Click(object sender, EventArgs e)
        {
            pnlCodeWordSearchII.Visible = !pnlCodeWordSearchII.Visible;
            if (pnlCodeWordSearchII.Visible)
            {
                btnToggleWordSearchII.Text = "Hide Code";
                btnToggleWordSearchII.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleWordSearchII.Text = "Show Code";
                btnToggleWordSearchII.CssClass = "toggle-code";
            }
        }
        #endregion
        #region UNION FIND - Button Handlers
        protected void btnToggleConnectedComponents_Click(object sender, EventArgs e)
        {
            pnlCodeConnectedComponents.Visible = !pnlCodeConnectedComponents.Visible;
            if (pnlCodeConnectedComponents.Visible)
            {
                btnToggleConnectedComponents.Text = "Hide Code";
                btnToggleConnectedComponents.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleConnectedComponents.Text = "Show Code";
                btnToggleConnectedComponents.CssClass = "toggle-code";
            }
        }

        protected void btnToggleRedundantConnection_Click(object sender, EventArgs e)
        {
            pnlCodeRedundantConnection.Visible = !pnlCodeRedundantConnection.Visible;
            if (pnlCodeRedundantConnection.Visible)
            {
                btnToggleRedundantConnection.Text = "Hide Code";
                btnToggleRedundantConnection.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleRedundantConnection.Text = "Show Code";
                btnToggleRedundantConnection.CssClass = "toggle-code";
            }
        }

        protected void btnToggleAccountsMerge_Click(object sender, EventArgs e)
        {
            pnlCodeAccountsMerge.Visible = !pnlCodeAccountsMerge.Visible;
            if (pnlCodeAccountsMerge.Visible)
            {
                btnToggleAccountsMerge.Text = "Hide Code";
                btnToggleAccountsMerge.CssClass = "toggle-code toggle-code-hide";
            }
            else
            {
                btnToggleAccountsMerge.Text = "Show Code";
                btnToggleAccountsMerge.CssClass = "toggle-code";
            }
        }
        #endregion
        //
    }
}