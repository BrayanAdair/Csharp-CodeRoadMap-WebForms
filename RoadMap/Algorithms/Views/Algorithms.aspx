<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Algorithms.aspx.cs" Inherits="CodeRoadMap_WebForms.RoadMap.Algorithms.Views.Algorithms" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .algorithm-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }

        .category-section {
            margin-bottom: 40px;
            background: #f8f9fa;
            border-radius: 8px;
            padding: 20px;
        }

        .category-title {
            color: #2c3e50;
            border-bottom: 3px solid #3498db;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }

        .algorithm-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(450px, 1fr));
            gap: 15px;
        }

        .algorithm-card {
            background: white;
            padding: 15px;
            border-radius: 6px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

            .algorithm-card h4 {
                color: #e74c3c;
                margin: 0 0 10px 0;
                font-size: 16px;
            }

        .result-box {
            background: #ecf0f1;
            padding: 10px;
            border-radius: 4px;
            font-family: monospace;
            font-size: 12px;
            margin-top: 10px;
            min-height: 50px;
            max-height: 150px;
            overflow-y: auto;
        }

        .code-box {
            background: #282c34;
            color: #abb2bf;
            padding: 15px;
            border-radius: 4px;
            font-family: 'Courier New', monospace;
            font-size: 11px;
            margin-top: 10px;
            position: relative;
            overflow-x: auto;
            max-height: 200px;
            overflow-y: auto;
        }

            .code-box .keyword {
                color: #c678dd;
            }

            .code-box .string {
                color: #98c379;
            }

            .code-box .number {
                color: #d19a66;
            }

            .code-box .comment {
                color: #5c6370;
                font-style: italic;
            }

            .code-box .type {
                color: #e5c07b;
            }

        .copy-btn {
            position: absolute;
            top: 5px;
            right: 5px;
            background: #61afef;
            color: white;
            border: none;
            padding: 4px 8px;
            border-radius: 3px;
            cursor: pointer;
            font-size: 10px;
            z-index: 10;
        }

            .copy-btn:hover {
                background: #528bcc;
            }

        .job-badge {
            background: #27ae60;
            color: white;
            padding: 2px 8px;
            border-radius: 3px;
            font-size: 11px;
            margin-left: 5px;
        }

        .complexity {
            font-size: 11px;
            color: #7f8c8d;
            font-style: italic;
            margin-top: 5px;
        }

        .toggle-code {
            background: #3498db;
            color: white;
            border: none;
            padding: 5px 10px;
            border-radius: 3px;
            cursor: pointer;
            font-size: 11px;
            margin-top: 5px;
        }

            .toggle-code:hover {
                background: #2980b9;
            }
    </style>
  <asp:UpdatePanel ID="UpdatePanelAlgorithms" runat="server" UpdateMode="Conditional">
   <ContentTemplate>
    <div class="algorithm-container">
        <h1 style="text-align: center; color: #2c3e50; margin-bottom: 40px;">
            <b>Algorithm Portfolio - C# Implementations</b>
        </h1>

        <!-- ARRAYS & STRINGS -->
        <div class="category-section">
            <h2 class="category-title">📊 ARRAYS & STRINGS</h2>
            <div class="algorithm-grid">
                <div class="algorithm-card">
                    <h4>Two Sum <span class="job-badge">JOB</span></h4>
                    <p class="complexity">Time: O(n) | Space: O(n)</p>
                       <asp:LinkButton ID="btnToggleTwoSum" runat="server" 
                            CssClass="toggle-code" 
                            OnClick="btnToggleTwoSum_Click"
                            Text="Show Code" />
                     <asp:Panel ID="pnlCodeTwoSum" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span>[] TwoSumHelper(<span class="keyword">int</span>[] nums, <span class="keyword">int</span> target)
                            {
                                <span class="type">Dictionary</span>&lt;<span class="keyword">int</span>, <span class="keyword">int</span>&gt; map = <span class="keyword">new</span> <span class="type">Dictionary</span>&lt;<span class="keyword">int</span>, <span class="keyword">int</span>&gt;();
                                <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; nums.Length; i++)
                                {
                                    <span class="keyword">int</span> complement = target - nums[i];
                                    <span class="keyword">if</span> (map.ContainsKey(complement))
                                    {
                                        <span class="keyword">return new int</span>[] { map[complement], i };
                                    }
                                    map[nums[i]] = i;
                                }
                                <span class="keyword">return new int</span>[] { };
                            }</pre>
                     </asp:Panel>
                    <asp:Label ID="lblTwoSum" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Three Sum</h4>
                    <p class="complexity">Time: O(n²) | Space: O(1)</p>
                      <asp:LinkButton ID="btnToggleThreeSum" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleThreeSum_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeThreeSum" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private</span> <span class="type">List</span>&lt;<span class="type">List</span>&lt;<span class="keyword">int</span>&gt;&gt; ThreeSumHelper(<span class="keyword">int</span>[] nums)
                        {
                            Array.Sort(nums);
                            <span class="type">List</span>&lt;<span class="type">List</span>&lt;<span class="keyword">int</span>&gt;&gt; result = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="type">List</span>&lt;<span class="keyword">int</span>&gt;&gt;();
                            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; nums.Length - <span class="number">2</span>; i++)
                            {
                                <span class="keyword">if</span> (i &gt; <span class="number">0</span> && nums[i] == nums[i - <span class="number">1</span>]) <span class="keyword">continue</span>;
                                <span class="keyword">int</span> left = i + <span class="number">1</span>, right = nums.Length - <span class="number">1</span>;
                                <span class="keyword">while</span> (left &lt; right)
                                {
                                    <span class="keyword">int</span> sum = nums[i] + nums[left] + nums[right];
                                    <span class="keyword">if</span> (sum == <span class="number">0</span>)
                                    {
                                        result.Add(<span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">int</span>&gt; { nums[i], nums[left], nums[right] });
                                        <span class="keyword">while</span> (left &lt; right && nums[left] == nums[left + <span class="number">1</span>]) left++;
                                        <span class="keyword">while</span> (left &lt; right && nums[right] == nums[right - <span class="number">1</span>]) right--;
                                        left++; right--;
                                    }
                                    <span class="keyword">else if</span> (sum &lt; <span class="number">0</span>) left++;
                                    <span class="keyword">else</span> right--;
                                }
                            }
                            <span class="keyword">return</span> result;
                        }</pre>
                   </asp:Panel>
                    <asp:Label ID="lblThreeSum" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Kadane's Algorithm</h4>
                    <p class="complexity">Time: O(n) | Space: O(1)</p>
                     <asp:LinkButton ID="btnToggleKadanes" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleKadanes_Click"
                        Text="Show Code" />
                   <asp:Panel ID="pnlCodeKadanes" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> KadanesHelper(<span class="keyword">int</span>[] arr)
                        {
                            <span class="keyword">int</span> maxSoFar = arr[<span class="number">0</span>];
                            <span class="keyword">int</span> maxEndingHere = arr[<span class="number">0</span>];
                            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">1</span>; i &lt; arr.Length; i++)
                            {
                                maxEndingHere = Math.Max(arr[i], maxEndingHere + arr[i]);
                                maxSoFar = Math.Max(maxSoFar, maxEndingHere);
                            }
                            <span class="keyword">return</span> maxSoFar;
                        }</pre>
                       </asp:Panel>
                    <asp:Label ID="lblKadanesAlgorithm" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Sliding Window</h4>
                    <p class="complexity">Time: O(n) | Space: O(k)</p>
                          <asp:LinkButton ID="btnToggleSlidingWindow" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleSlidingWindow_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeSlidingWindow" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private</span> <span class="type">List</span>&lt;<span class="keyword">int</span>&gt; SlidingWindowHelper(<span class="keyword">int</span>[] arr, <span class="keyword">int</span> k)
                            {
                                <span class="type">List</span>&lt;<span class="keyword">int</span>&gt; result = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">int</span>&gt;();
                                <span class="type">LinkedList</span>&lt;<span class="keyword">int</span>&gt; deque = <span class="keyword">new</span> <span class="type">LinkedList</span>&lt;<span class="keyword">int</span>&gt;();
                                <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; arr.Length; i++)
                                {
                                    <span class="keyword">if</span> (deque.Count &gt; <span class="number">0</span> && deque.First.Value &lt; i - k + <span class="number">1</span>)
                                        deque.RemoveFirst();
                                    <span class="keyword">while</span> (deque.Count &gt; <span class="number">0</span> && arr[deque.Last.Value] &lt; arr[i])
                                        deque.RemoveLast();
                                    deque.AddLast(i);
                                    <span class="keyword">if</span> (i &gt;= k - <span class="number">1</span>)
                                        result.Add(arr[deque.First.Value]);
                                }
                                <span class="keyword">return</span> result;
                            }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblSlidingWindow" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Longest Substring Without Repeating</h4>
                    <p class="complexity">Time: O(n) | Space: O(min(m,n))</p>
                        <asp:LinkButton ID="btnToggleLongestSubstring" runat="server" 
                            CssClass="toggle-code" 
                            OnClick="btnToggleLongestSubstring_Click"
                            Text="Show Code" />
                    <asp:Panel ID="pnlCodeLongestSubstring" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> LongestSubstringWithoutRepeatingCharactersHelper(<span class="keyword">string</span> s)
                        {
                            <span class="keyword">int</span> n = s.Length, ans = <span class="number">0</span>;
                            <span class="type">Dictionary</span>&lt;<span class="keyword">char</span>, <span class="keyword">int</span>&gt; map = <span class="keyword">new</span> <span class="type">Dictionary</span>&lt;<span class="keyword">char</span>, <span class="keyword">int</span>&gt;();
                            <span class="keyword">for</span> (<span class="keyword">int</span> j = <span class="number">0</span>, i = <span class="number">0</span>; j &lt; n; j++)
                            {
                                <span class="keyword">if</span> (map.ContainsKey(s[j]))
                                {
                                    i = Math.Max(map[s[j]], i);
                                }
                                ans = Math.Max(ans, j - i + <span class="number">1</span>);
                                map[s[j]] = j + <span class="number">1</span>;
                            }
                            <span class="keyword">return</span> ans;
                        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblLongestSubstringWithoutRepeatingCharacters" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Dutch National Flag</h4>
                    <p class="complexity">Time: O(n) | Space: O(1)</p>
                        <asp:LinkButton ID="btnToggleDutchFlag" runat="server" 
                            CssClass="toggle-code" 
                            OnClick="btnToggleDutchFlag_Click"
                            Text="Show Code" />
                     <asp:Panel ID="pnlCodeDutchFlag" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private void</span> DutchNationalFlagHelper(<span class="keyword">int</span>[] arr)
                        {
                            <span class="keyword">int</span> low = <span class="number">0</span>, mid = <span class="number">0</span>, high = arr.Length - <span class="number">1</span>;
                            <span class="keyword">while</span> (mid &lt;= high)
                            {
                                <span class="keyword">if</span> (arr[mid] == <span class="number">0</span>)
                                {
                                    Swap(arr, low, mid);
                                    low++; mid++;
                                }
                                <span class="keyword">else if</span> (arr[mid] == <span class="number">1</span>)
                                {
                                    mid++;
                                }
                                <span class="keyword">else</span>
                                {
                                    Swap(arr, mid, high);
                                    high--;
                                }
                            }
                        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblDutchNationalFlag" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Product of Array Except Self</h4>
                    <p class="complexity">Time: O(n) | Space: O(1)</p>
                        <asp:LinkButton ID="btnToggleProductArray" runat="server" 
                            CssClass="toggle-code" 
                            OnClick="btnToggleProductArray_Click"
                            Text="Show Code" />
                    <asp:Panel ID="pnlCodeProductArray" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span>[] ProductOfArrayExceptSelfHelper(<span class="keyword">int</span>[] nums)
                        {
                            <span class="keyword">int</span> n = nums.Length;
                            <span class="keyword">int</span>[] result = <span class="keyword">new int</span>[n];
                            result[<span class="number">0</span>] = <span class="number">1</span>;
                            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">1</span>; i &lt; n; i++)
                            {
                                result[i] = result[i - <span class="number">1</span>] * nums[i - <span class="number">1</span>];
                            }
                            <span class="keyword">int</span> rightProduct = <span class="number">1</span>;
                            <span class="keyword">for</span> (<span class="keyword">int</span> i = n - <span class="number">1</span>; i &gt;= <span class="number">0</span>; i--)
                            {
                                result[i] *= rightProduct;
                                rightProduct *= nums[i];
                            }
                            <span class="keyword">return</span> result;
                        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblProductOfArrayExceptSelf" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Trapping Rain Water</h4>
                    <p class="complexity">Time: O(n) | Space: O(1)</p>
                     <asp:LinkButton ID="btnToggleTrappingWater" runat="server" 
                         CssClass="toggle-code" 
                         OnClick="btnToggleTrappingWater_Click"
                         Text="Show Code" />
                    <asp:Panel ID="pnlCodeTrappingWater" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> TrappingRainWaterHelper(<span class="keyword">int</span>[] height)
                        {
                            <span class="keyword">int</span> left = <span class="number">0</span>, right = height.Length - <span class="number">1</span>;
                            <span class="keyword">int</span> leftMax = <span class="number">0</span>, rightMax = <span class="number">0</span>;
                            <span class="keyword">int</span> waterTrapped = <span class="number">0</span>;
                            <span class="keyword">while</span> (left &lt; right)
                            {
                                <span class="keyword">if</span> (height[left] &lt; height[right])
                                {
                                    <span class="keyword">if</span> (height[left] &gt;= leftMax)
                                        leftMax = height[left];
                                    <span class="keyword">else</span>
                                        waterTrapped += leftMax - height[left];
                                    left++;
                                }
                                <span class="keyword">else</span>
                                {
                                    <span class="keyword">if</span> (height[right] &gt;= rightMax)
                                        rightMax = height[right];
                                    <span class="keyword">else</span>
                                        waterTrapped += rightMax - height[right];
                                    right--;
                                }
                            }
                            <span class="keyword">return</span> waterTrapped;
                        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblTrappingRainWater" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Longest Palindromic Substring</h4>
                    <p class="complexity">Time: O(n²) | Space: O(1)</p>
                      <asp:LinkButton ID="btnToggleLongestPalindrome" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleLongestPalindrome_Click"
                        Text="Show Code" />
                     <asp:Panel ID="pnlCodeLongestPalindrome" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private string</span> LongestPalindromicSubstringHelper(<span class="keyword">string</span> s)
                        {
                            <span class="keyword">if</span> (<span class="keyword">string</span>.IsNullOrEmpty(s)) <span class="keyword">return</span> <span class="string">""</span>;
                            <span class="keyword">int</span> start = <span class="number">0</span>, end = <span class="number">0</span>;
                            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; s.Length; i++)
                            {
                                <span class="keyword">int</span> len1 = ExpandAroundCenter(s, i, i);
                                <span class="keyword">int</span> len2 = ExpandAroundCenter(s, i, i + <span class="number">1</span>);
                                <span class="keyword">int</span> len = Math.Max(len1, len2);
                                <span class="keyword">if</span> (len &gt; end - start)
                                {
                                    start = i - (len - <span class="number">1</span>) / <span class="number">2</span>;
                                    end = i + len / <span class="number">2</span>;
                                }
                            }
                            <span class="keyword">return</span> s.Substring(start, end - start + <span class="number">1</span>);
                        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblLongestPalindromicSubstring" runat="server" CssClass="result-box" />
                </div>
            </div>
        </div>
        <!-- LINKED LISTS -->
        <div class="category-section">
            <h2 class="category-title">🔗 LINKED LISTS</h2>
            <div class="algorithm-grid">
                <div class="algorithm-card">
                    <h4>Reverse Linked List (Iterative) <span class="job-badge">JOB</span></h4>
                    <p class="complexity">Time: O(n) | Space: O(1)</p>
                   <asp:LinkButton ID="btnToggleReverseIterative" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleReverseIterative_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlToggleReverseIterative" runat="server" Visible="false" CssClass="code-box">
                        <button type="button" class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private</span> <span class="type">ListNode</span> ReverseLinkedListIterativeHelper(<span class="type">ListNode</span> head)
                        {
                            <span class="type">ListNode</span> prev = <span class="keyword">null</span>;
                            <span class="type">ListNode</span> current = head;
                            <span class="keyword">while</span> (current != <span class="keyword">null</span>)
                            {
                                <span class="type">ListNode</span> nextTemp = current.next;
                                current.next = prev;
                                prev = current;
                                current = nextTemp;
                            }
                            <span class="keyword">return</span> prev;
                        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblReverseLinkedListIterative" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Reverse Linked List (Recursive)</h4>
                    <p class="complexity">Time: O(n) | Space: O(n)</p>
                    <asp:LinkButton ID="btnToggleReverseRecursive" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleReverseRecursive_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlToggleReverseRecursive" runat="server" Visible="false" CssClass="code-box">
                        <button type="button"  class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private</span> <span class="type">ListNode</span> ReverseLinkedListRecursiveHelper(<span class="type">ListNode</span> head)
                        {
                            <span class="keyword">if</span> (head == <span class="keyword">null</span> || head.next == <span class="keyword">null</span>) <span class="keyword">return</span> head;
                            <span class="type">ListNode</span> p = ReverseLinkedListRecursiveHelper(head.next);
                            head.next.next = head;
                            head.next = <span class="keyword">null</span>;
                            <span class="keyword">return</span> p;
                        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblReverseLinkedListRecursive" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Detect Cycle in Linked List</h4>
                    <p class="complexity">Time: O(n) | Space: O(1)</p>
                    <asp:LinkButton ID="btnToggleDetectCycle" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleDetectCycle_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlToggleDetectCycle" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private bool</span> DetectCycleInLinkedListHelper(<span class="type">ListNode</span> head)
                        {
                            <span class="keyword">if</span> (head == <span class="keyword">null</span>) <span class="keyword">return false</span>;
                            <span class="type">ListNode</span> slow = head;
                            <span class="type">ListNode</span> fast = head;
                            <span class="keyword">while</span> (fast != <span class="keyword">null</span> && fast.next != <span class="keyword">null</span>)
                            {
                                slow = slow.next;
                                fast = fast.next.next;
                                <span class="keyword">if</span> (slow == fast) <span class="keyword">return true</span>;
                            }
                            <span class="keyword">return false</span>;
                        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblDetectCycleInLinkedList" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>LRU Cache <span class="job-badge">JOB</span></h4>
                    <p class="complexity">Time: O(1) | Space: O(capacity)</p>
                    <asp:LinkButton ID="btnToggleLRUCache" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleLRUCache_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlToggleLRUCache" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">public class</span> <span class="type">LRUCache</span>
                    {
                        <span class="keyword">private int</span> capacity;
                        <span class="keyword">private</span> <span class="type">Dictionary</span>&lt;<span class="keyword">int</span>, <span class="type">DLinkedNode</span>&gt; cache;
                        <span class="keyword">private</span> <span class="type">DLinkedNode</span> head, tail;

                        <span class="keyword">public int</span> Get(<span class="keyword">int</span> key)
                        {
                            <span class="keyword">if</span> (!cache.ContainsKey(key))
                                <span class="keyword">return</span> -<span class="number">1</span>;
                            <span class="type">DLinkedNode</span> node = cache[key];
                            MoveToHead(node);
                            <span class="keyword">return</span> node.value;
                        }

                        <span class="keyword">public void</span> Put(<span class="keyword">int</span> key, <span class="keyword">int</span> value)
                        {
                            <span class="keyword">if</span> (cache.ContainsKey(key))
                            {
                                <span class="type">DLinkedNode</span> node = cache[key];
                                node.value = value;
                                MoveToHead(node);
                            }
                            <span class="keyword">else</span>
                            {
                                <span class="type">DLinkedNode</span> newNode = <span class="keyword">new</span> <span class="type">DLinkedNode</span>(key, value);
                                cache[key] = newNode;
                                AddToHead(newNode);
                                <span class="comment">// eviction logic...</span>
                            }
                        }
                    }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblLRUCache" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Find Middle Node</h4>
                    <p class="complexity">Time: O(n) | Space: O(1)</p>
                    <asp:LinkButton ID="btnToggleFindMiddle" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleFindMiddle_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeToggleFindMiddle" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private</span> <span class="type">ListNode</span> FindMiddleNodeHelper(<span class="type">ListNode</span> head)
                        {
                            <span class="keyword">if</span> (head == <span class="keyword">null</span>) <span class="keyword">return null</span>;
                            <span class="type">ListNode</span> slow = head;
                            <span class="type">ListNode</span> fast = head;
                            <span class="keyword">while</span> (fast != <span class="keyword">null</span> && fast.next != <span class="keyword">null</span>)
                            {
                                slow = slow.next;
                                fast = fast.next.next;
                            }
                            <span class="keyword">return</span> slow;
                        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblFindMiddleNode" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Merge Sort <span class="job-badge">JOB</span></h4>
                    <p class="complexity">Time: O(n log n) | Space: O(n)</p>
                    <button class="toggle-code" onclick="toggleCode(this)">Show Code</button>
                    <div class="code-box" style="display: none;">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private void</span> MergeSortHelper(<span class="keyword">int</span>[] arr, <span class="keyword">int</span> left, <span class="keyword">int</span> right)
                        {
                            <span class="keyword">if</span> (left &lt; right)
                            {
                                <span class="keyword">int</span> mid = (left + right) / <span class="number">2</span>;
                                MergeSortHelper(arr, left, mid);
                                MergeSortHelper(arr, mid + <span class="number">1</span>, right);
                                Merge(arr, left, mid, right);
                            }
                        }</pre>
                    </div>
                    <asp:Label ID="lblMergeSort" runat="server" CssClass="result-box" />
                </div>
            </div>
        </div>
        <!-- TREES & GRAPHS -->
        <div class="category-section">
            <h2 class="category-title">🌳 TREES & GRAPHS</h2>
            <div class="algorithm-grid">
                <div class="algorithm-card">
                    <h4>Binary Search</h4>
                    <p class="complexity">Time: O(log n) | Space: O(log n)</p>
                    <asp:LinkButton ID="btnToggleBinarySearch" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleBinarySearch_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeBinarySearch" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> BinarySearchHelper(<span class="keyword">int</span>[] arr, <span class="keyword">int</span> l, <span class="keyword">int</span> r, <span class="keyword">int</span> x)
        {
            <span class="keyword">if</span> (r &gt;= l)
            {
                <span class="keyword">int</span> mid = l + (r - l) / <span class="number">2</span>;
                <span class="keyword">if</span> (arr[mid] == x)
                    <span class="keyword">return</span> mid;
                <span class="keyword">if</span> (arr[mid] &gt; x)
                    <span class="keyword">return</span> BinarySearchHelper(arr, l, mid - <span class="number">1</span>, x);
                <span class="keyword">return</span> BinarySearchHelper(arr, mid + <span class="number">1</span>, r, x);
            }
            <span class="keyword">return</span> -<span class="number">1</span>;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblBinarySearch" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Inorder Traversal</h4>
                    <p class="complexity">Time: O(n) | Space: O(h)</p>
                    <asp:LinkButton ID="btnToggleInorder" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleInorder_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeInorder" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private void</span> InorderHelper(<span class="type">TreeNode</span> node, <span class="type">List</span>&lt;<span class="keyword">int</span>&gt; result)
        {
            <span class="keyword">if</span> (node != <span class="keyword">null</span>)
            {
                InorderHelper(node.left, result);
                result.Add(node.data);
                InorderHelper(node.right, result);
            }
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblInorderTraversalTree" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Preorder Traversal</h4>
                    <p class="complexity">Time: O(n) | Space: O(h)</p>
                    <asp:LinkButton ID="btnTogglePreorder" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnTogglePreorder_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodePreorder" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private void</span> PreorderHelper(<span class="type">TreeNode</span> node, <span class="type">List</span>&lt;<span class="keyword">int</span>&gt; result)
        {
            <span class="keyword">if</span> (node != <span class="keyword">null</span>)
            {
                result.Add(node.data);
                PreorderHelper(node.left, result);
                PreorderHelper(node.right, result);
            }
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblPreOrderTraversal" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Postorder Traversal</h4>
                    <p class="complexity">Time: O(n) | Space: O(h)</p>
                    <asp:LinkButton ID="btnTogglePostorder" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnTogglePostorder_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodePostorder" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private void</span> PostorderHelper(<span class="type">TreeNode</span> node, <span class="type">List</span>&lt;<span class="keyword">int</span>&gt; result)
        {
            <span class="keyword">if</span> (node != <span class="keyword">null</span>)
            {
                PostorderHelper(node.left, result);
                PostorderHelper(node.right, result);
                result.Add(node.data);
            }
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblPostOrderTraversal" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Level Order Traversal (BFS)</h4>
                    <p class="complexity">Time: O(n) | Space: O(w)</p>
                    <asp:LinkButton ID="btnToggleLevelOrder" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleLevelOrder_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeLevelOrder" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private</span> <span class="type">List</span>&lt;<span class="type">List</span>&lt;<span class="keyword">int</span>&gt;&gt; LevelOrderHelper(<span class="type">TreeNode</span> root)
        {
            <span class="type">List</span>&lt;<span class="type">List</span>&lt;<span class="keyword">int</span>&gt;&gt; result = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="type">List</span>&lt;<span class="keyword">int</span>&gt;&gt;();
            <span class="keyword">if</span> (root == <span class="keyword">null</span>) <span class="keyword">return</span> result;
            <span class="type">Queue</span>&lt;<span class="type">TreeNode</span>&gt; queue = <span class="keyword">new</span> <span class="type">Queue</span>&lt;<span class="type">TreeNode</span>&gt;();
            queue.Enqueue(root);
            <span class="keyword">while</span> (queue.Count &gt; <span class="number">0</span>)
            {
                <span class="keyword">int</span> levelSize = queue.Count;
                <span class="type">List</span>&lt;<span class="keyword">int</span>&gt; currentLevel = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">int</span>&gt;();
                <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; levelSize; i++)
                {
                    <span class="type">TreeNode</span> node = queue.Dequeue();
                    currentLevel.Add(node.data);
                    <span class="keyword">if</span> (node.left != <span class="keyword">null</span>) queue.Enqueue(node.left);
                    <span class="keyword">if</span> (node.right != <span class="keyword">null</span>) queue.Enqueue(node.right);
                }
                result.Add(currentLevel);
            }
            <span class="keyword">return</span> result;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblLevelOrderTraversal" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Lowest Common Ancestor <span class="job-badge">JOB</span></h4>
                    <p class="complexity">Time: O(n) | Space: O(h)</p>
                    <asp:LinkButton ID="btnToggleLCA" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleLCA_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeLCA" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private</span> <span class="type">TreeNode</span> LowestCommonAncestorHelper(<span class="type">TreeNode</span> root, <span class="type">TreeNode</span> p, <span class="type">TreeNode</span> q)
        {
            <span class="keyword">if</span> (root == <span class="keyword">null</span> || root == p || root == q) <span class="keyword">return</span> root;
            <span class="type">TreeNode</span> left = LowestCommonAncestorHelper(root.left, p, q);
            <span class="type">TreeNode</span> right = LowestCommonAncestorHelper(root.right, p, q);
            <span class="keyword">if</span> (left != <span class="keyword">null</span> && right != <span class="keyword">null</span>) <span class="keyword">return</span> root;
            <span class="keyword">return</span> left ?? right;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblLowestCommonAncestor" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Validate BST</h4>
                    <p class="complexity">Time: O(n) | Space: O(h)</p>
                    <asp:LinkButton ID="btnToggleValidateBST" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleValidateBST_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeValidateBST" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private bool</span> ValidateBSTHelper(<span class="type">TreeNode</span> node, <span class="keyword">int</span>? min, <span class="keyword">int</span>? max)
        {
            <span class="keyword">if</span> (node == <span class="keyword">null</span>) <span class="keyword">return true</span>;
            <span class="keyword">if</span> ((min.HasValue && node.data &lt;= min.Value) || 
                (max.HasValue && node.data &gt;= max.Value))
                <span class="keyword">return false</span>;
            <span class="keyword">return</span> ValidateBSTHelper(node.left, min, node.data) && 
                    ValidateBSTHelper(node.right, node.data, max);
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblValidateBST" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Serialize/Deserialize Tree</h4>
                    <p class="complexity">Time: O(n) | Space: O(n)</p>
                    <asp:LinkButton ID="btnToggleSerialize" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleSerialize_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeSerialize" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private string</span> Serialize(<span class="type">TreeNode</span> root)
        {
            <span class="keyword">if</span> (root == <span class="keyword">null</span>) <span class="keyword">return</span> <span class="string">"null"</span>;
            <span class="keyword">return</span> root.data + <span class="string">","</span> + Serialize(root.left) + <span class="string">","</span> + Serialize(root.right);
        }

        <span class="keyword">private</span> <span class="type">TreeNode</span> Deserialize(<span class="keyword">string</span> data)
        {
            <span class="type">Queue</span>&lt;<span class="keyword">string</span>&gt; nodes = <span class="keyword">new</span> <span class="type">Queue</span>&lt;<span class="keyword">string</span>&gt;(data.Split(<span class="string">','</span>));
            <span class="keyword">return</span> DeserializeHelper(nodes);
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblSerializeDeserializeTree" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Number of Islands <span class="job-badge">JOB</span></h4>
                    <p class="complexity">Time: O(m×n) | Space: O(m×n)</p>
                    <asp:LinkButton ID="btnToggleIslands" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleIslands_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeIslands" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> NumberOfIslandsHelper(<span class="keyword">char</span>[][] grid)
        {
            <span class="keyword">if</span> (grid == <span class="keyword">null</span> || grid.Length == <span class="number">0</span>) <span class="keyword">return</span> <span class="number">0</span>;
            <span class="keyword">int</span> numIslands = <span class="number">0</span>;
            <span class="keyword">int</span> rows = grid.Length;
            <span class="keyword">int</span> cols = grid[<span class="number">0</span>].Length;
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; rows; i++)
            {
                <span class="keyword">for</span> (<span class="keyword">int</span> j = <span class="number">0</span>; j &lt; cols; j++)
                {
                    <span class="keyword">if</span> (grid[i][j] == <span class="string">'1'</span>)
                    {
                        numIslands++;
                        DFS(grid, i, j);
                    }
                }
            }
            <span class="keyword">return</span> numIslands;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblNumberOfIslands" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Word Ladder (BFS)</h4>
                    <p class="complexity">Time: O(M²×N) | Space: O(M×N)</p>
                    <asp:LinkButton ID="btnToggleWordLadder" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleWordLadder_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeWordLadder" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> WordLadderHelper(<span class="keyword">string</span> beginWord, <span class="keyword">string</span> endWord, <span class="type">List</span>&lt;<span class="keyword">string</span>&gt; wordList)
        {
            <span class="type">HashSet</span>&lt;<span class="keyword">string</span>&gt; wordSet = <span class="keyword">new</span> <span class="type">HashSet</span>&lt;<span class="keyword">string</span>&gt;(wordList);
            <span class="keyword">if</span> (!wordSet.Contains(endWord)) <span class="keyword">return</span> <span class="number">0</span>;

            <span class="type">Queue</span>&lt;<span class="type">WordNode</span>&gt; queue = <span class="keyword">new</span> <span class="type">Queue</span>&lt;<span class="type">WordNode</span>&gt;();
            queue.Enqueue(<span class="keyword">new</span> <span class="type">WordNode</span>(beginWord, <span class="number">1</span>));

            <span class="keyword">while</span> (queue.Count &gt; <span class="number">0</span>)
            {
                <span class="type">WordNode</span> current = queue.Dequeue();
                <span class="comment">// BFS logic...</span>
            }
            <span class="keyword">return</span> <span class="number">0</span>;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblWordLadder" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Course Schedule</h4>
                    <p class="complexity">Time: O(V+E) | Space: O(V+E)</p>
                    <asp:LinkButton ID="btnToggleCourseSchedule" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleCourseSchedule_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeCourseSchedule" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private bool</span> CourseScheduleHelper(<span class="keyword">int</span> numCourses, <span class="keyword">int</span>[][] prerequisites)
        {
            <span class="type">List</span>&lt;<span class="keyword">int</span>&gt;[] graph = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">int</span>&gt;[numCourses];
            <span class="keyword">int</span>[] inDegree = <span class="keyword">new int</span>[numCourses];
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; numCourses; i++)
                graph[i] = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">int</span>&gt;();
            <span class="keyword">foreach</span> (<span class="keyword">var</span> pre <span class="keyword">in</span> prerequisites)
            {
                graph[pre[<span class="number">1</span>]].Add(pre[<span class="number">0</span>]);
                inDegree[pre[<span class="number">0</span>]]++;
            }
            <span class="comment">// Topological sort logic...</span>
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblCourseSchedule" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Clone Graph</h4>
                    <p class="complexity">Time: O(V+E) | Space: O(V)</p>
                    <asp:LinkButton ID="btnToggleCloneGraph" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleCloneGraph_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeCloneGraph" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private</span> <span class="type">Node</span> CloneGraphHelper(<span class="type">Node</span> node)
        {
            <span class="keyword">if</span> (node == <span class="keyword">null</span>) <span class="keyword">return null</span>;
            <span class="type">Dictionary</span>&lt;<span class="type">Node</span>, <span class="type">Node</span>&gt; map = <span class="keyword">new</span> <span class="type">Dictionary</span>&lt;<span class="type">Node</span>, <span class="type">Node</span>&gt;();
            <span class="keyword">return</span> CloneDFS(node, map);
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblCloneGraph" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Prim's Algorithm (MST)</h4>
                    <p class="complexity">Time: O(V²) | Space: O(V)</p>
                    <asp:LinkButton ID="btnTogglePrims" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnTogglePrims_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodePrims" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span>[] PrimsHelper(<span class="keyword">int</span>[,] graph)
        {
            <span class="keyword">int</span> V = graph.GetLength(<span class="number">0</span>);
            <span class="keyword">int</span>[] parent = <span class="keyword">new int</span>[V];
            <span class="keyword">int</span>[] key = <span class="keyword">new int</span>[V];
            <span class="keyword">bool</span>[] mstSet = <span class="keyword">new bool</span>[V];
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; V; i++)
            {
                key[i] = <span class="keyword">int</span>.MaxValue;
                mstSet[i] = <span class="keyword">false</span>;
            }
            key[<span class="number">0</span>] = <span class="number">0</span>;
            parent[<span class="number">0</span>] = -<span class="number">1</span>;
            <span class="comment">// MST construction logic...</span>
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblPrimsAlgorithm" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Breadth First Search</h4>
                    <p class="complexity">Time: O(V+E) | Space: O(V)</p>
                    <asp:LinkButton ID="btnToggleBFS" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleBFS_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeBFS" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">public void</span> BFS(<span class="keyword">int</span> v, <span class="keyword">bool</span>[] visited, <span class="type">List</span>&lt;<span class="keyword">int</span>&gt; result)
        {
            <span class="type">Queue</span>&lt;<span class="keyword">int</span>&gt; queue = <span class="keyword">new</span> <span class="type">Queue</span>&lt;<span class="keyword">int</span>&gt;();
            visited[v] = <span class="keyword">true</span>;
            queue.Enqueue(v);
            <span class="keyword">while</span> (queue.Count != <span class="number">0</span>)
            {
                v = queue.Dequeue();
                result.Add(v);
                <span class="keyword">foreach</span> (<span class="keyword">int</span> neighbor <span class="keyword">in</span> adj[v])
                {
                    <span class="keyword">if</span> (!visited[neighbor])
                    {
                        visited[neighbor] = <span class="keyword">true</span>;
                        queue.Enqueue(neighbor);
                    }
                }
            }
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblBreadthFirstSearch" runat="server" CssClass="result-box" />
                </div>
            </div>
        </div>
        <!-- DYNAMIC PROGRAMMING -->
        <div class="category-section">
            <h2 class="category-title">💡 DYNAMIC PROGRAMMING</h2>
            <div class="algorithm-grid">
                <div class="algorithm-card">
                    <h4>Fibonacci Sequence</h4>
                    <p class="complexity">Time: O(2^n) recursive | Space: O(n)</p>
                    <asp:LinkButton ID="btnToggleFibonacci" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleFibonacci_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeFibonacci" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> FibonacciHelper(<span class="keyword">int</span> n)
        {
            <span class="keyword">if</span> (n &lt;= <span class="number">1</span>)
                <span class="keyword">return</span> n;
            <span class="keyword">return</span> FibonacciHelper(n - <span class="number">1</span>) + FibonacciHelper(n - <span class="number">2</span>);
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblFibonacci" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Euclidean Algorithm (GCD)</h4>
                    <p class="complexity">Time: O(log min(a,b)) | Space: O(log min(a,b))</p>
                    <asp:LinkButton ID="btnToggleGCD" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleGCD_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeGCD" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> GCDHelper(<span class="keyword">int</span> a, <span class="keyword">int</span> b)
        {
            <span class="keyword">if</span> (b == <span class="number">0</span>)
                <span class="keyword">return</span> a;
            <span class="keyword">return</span> GCDHelper(b, a % b);
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblEuclideansAlgorithm" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Climbing Stairs</h4>
                    <p class="complexity">Time: O(n) | Space: O(n)</p>
                    <asp:LinkButton ID="btnToggleClimbingStairs" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleClimbingStairs_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeClimbingStairs" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> ClimbingStairsHelper(<span class="keyword">int</span> n)
        {
            <span class="keyword">if</span> (n &lt;= <span class="number">1</span>) <span class="keyword">return</span> <span class="number">1</span>;
            <span class="keyword">int</span>[] dp = <span class="keyword">new int</span>[n + <span class="number">1</span>];
            dp[<span class="number">0</span>] = <span class="number">1</span>;
            dp[<span class="number">1</span>] = <span class="number">1</span>;
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">2</span>; i &lt;= n; i++)
            {
                dp[i] = dp[i - <span class="number">1</span>] + dp[i - <span class="number">2</span>];
            }
            <span class="keyword">return</span> dp[n];
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblClimbingStairs" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Coin Change <span class="job-badge">JOB</span></h4>
                    <p class="complexity">Time: O(amount×n) | Space: O(amount)</p>
                    <asp:LinkButton ID="btnToggleCoinChange" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleCoinChange_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeCoinChange" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> CoinChangeHelper(<span class="keyword">int</span>[] coins, <span class="keyword">int</span> amount)
        {
            <span class="keyword">int</span>[] dp = <span class="keyword">new int</span>[amount + <span class="number">1</span>];
            dp[<span class="number">0</span>] = <span class="number">1</span>;
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">1</span>; i &lt;= amount; i++)
            {
                <span class="keyword">foreach</span> (<span class="keyword">var</span> coin <span class="keyword">in</span> coins)
                {
                    <span class="keyword">if</span> (i - coin &gt;= <span class="number">0</span>)
                    {
                        dp[i] += dp[i - coin];
                    }
                }
            }
            <span class="keyword">return</span> dp[amount];
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblCoinChange" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Longest Common Subsequence</h4>
                    <p class="complexity">Time: O(m×n) | Space: O(m×n)</p>
                    <asp:LinkButton ID="btnToggleLCS" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleLCS_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeLCS" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> LongestCommonSubsequenceHelper(<span class="keyword">string</span> text1, <span class="keyword">string</span> text2)
        {
            <span class="keyword">int</span> m = text1.Length;
            <span class="keyword">int</span> n = text2.Length;
            <span class="keyword">int</span>[,] dp = <span class="keyword">new int</span>[m + <span class="number">1</span>, n + <span class="number">1</span>];
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">1</span>; i &lt;= m; i++)
            {
                <span class="keyword">for</span> (<span class="keyword">int</span> j = <span class="number">1</span>; j &lt;= n; j++)
                {
                    <span class="keyword">if</span> (text1[i - <span class="number">1</span>] == text2[j - <span class="number">1</span>])
                        dp[i, j] = dp[i - <span class="number">1</span>, j - <span class="number">1</span>] + <span class="number">1</span>;
                    <span class="keyword">else</span>
                        dp[i, j] = Math.Max(dp[i - <span class="number">1</span>, j], dp[i, j - <span class="number">1</span>]);
                }
            }
            <span class="keyword">return</span> dp[m, n];
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblLongestCommonSubsequence" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Longest Increasing Subsequence</h4>
                    <p class="complexity">Time: O(n log n) | Space: O(n)</p>
                    <asp:LinkButton ID="btnToggleLIS" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleLIS_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeLIS" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> LongestIncreasingSubsequenceHelper(<span class="keyword">int</span>[] nums)
        {
            <span class="keyword">if</span> (nums.Length == <span class="number">0</span>) <span class="keyword">return</span> <span class="number">0</span>;
            <span class="type">List</span>&lt;<span class="keyword">int</span>&gt; lis = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">int</span>&gt;();
            <span class="keyword">foreach</span> (<span class="keyword">var</span> num <span class="keyword">in</span> nums)
            {
                <span class="keyword">int</span> index = lis.BinarySearch(num);
                <span class="keyword">if</span> (index &lt; <span class="number">0</span>) index = ~index;
                <span class="keyword">if</span> (index == lis.Count)
                    lis.Add(num);
                <span class="keyword">else</span>
                    lis[index] = num;
            }
            <span class="keyword">return</span> lis.Count;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblLongestIncreasingSubsequence" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Edit Distance</h4>
                    <p class="complexity">Time: O(m×n) | Space: O(m×n)</p>
                    <asp:LinkButton ID="btnToggleEditDistance" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleEditDistance_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeEditDistance" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> EditDistanceHelper(<span class="keyword">string</span> word1, <span class="keyword">string</span> word2)
        {
            <span class="keyword">int</span> m = word1.Length;
            <span class="keyword">int</span> n = word2.Length;
            <span class="keyword">int</span>[,] dp = <span class="keyword">new int</span>[m + <span class="number">1</span>, n + <span class="number">1</span>];
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt;= m; i++)
                dp[i, <span class="number">0</span>] = i;
            <span class="keyword">for</span> (<span class="keyword">int</span> j = <span class="number">0</span>; j &lt;= n; j++)
                dp[<span class="number">0</span>, j] = j;
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">1</span>; i &lt;= m; i++)
            {
                <span class="keyword">for</span> (<span class="keyword">int</span> j = <span class="number">1</span>; j &lt;= n; j++)
                {
                    <span class="keyword">if</span> (word1[i - <span class="number">1</span>] == word2[j - <span class="number">1</span>])
                        dp[i, j] = dp[i - <span class="number">1</span>, j - <span class="number">1</span>];
                    <span class="keyword">else</span>
                        dp[i, j] = Math.Min(Math.Min(dp[i - <span class="number">1</span>, j] + <span class="number">1</span>, dp[i, j - <span class="number">1</span>] + <span class="number">1</span>), dp[i - <span class="number">1</span>, j - <span class="number">1</span>] + <span class="number">1</span>);
                }
            }
            <span class="keyword">return</span> dp[m, n];
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblEditDistance" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>House Robber</h4>
                    <p class="complexity">Time: O(n) | Space: O(n)</p>
                    <asp:LinkButton ID="btnToggleHouseRobber" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleHouseRobber_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeHouseRobber" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> HouseRobberHelper(<span class="keyword">int</span>[] nums)
        {
            <span class="keyword">if</span> (nums.Length == <span class="number">0</span>) <span class="keyword">return</span> <span class="number">0</span>;
            <span class="keyword">if</span> (nums.Length == <span class="number">1</span>) <span class="keyword">return</span> nums[<span class="number">0</span>];
            <span class="keyword">int</span>[] dp = <span class="keyword">new int</span>[nums.Length];
            dp[<span class="number">0</span>] = nums[<span class="number">0</span>];
            dp[<span class="number">1</span>] = Math.Max(nums[<span class="number">0</span>], nums[<span class="number">1</span>]);
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">2</span>; i &lt; nums.Length; i++)
            {
                dp[i] = Math.Max(dp[i - <span class="number">1</span>], dp[i - <span class="number">2</span>] + nums[i]);
            }
            <span class="keyword">return</span> dp[nums.Length - <span class="number">1</span>];
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblHouseRobber" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>0/1 Knapsack</h4>
                    <p class="complexity">Time: O(n×W) | Space: O(n×W)</p>
                    <asp:LinkButton ID="btnToggleKnapsack" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleKnapsack_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeKnapsack" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> KnapsackHelper(<span class="keyword">int</span>[] weights, <span class="keyword">int</span>[] values, <span class="keyword">int</span> capacity)
        {
            <span class="keyword">int</span> n = weights.Length;
            <span class="keyword">int</span>[,] dp = <span class="keyword">new int</span>[n + <span class="number">1</span>, capacity + <span class="number">1</span>];
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">1</span>; i &lt;= n; i++)
            {
                <span class="keyword">for</span> (<span class="keyword">int</span> w = <span class="number">0</span>; w &lt;= capacity; w++)
                {
                    <span class="keyword">if</span> (weights[i - <span class="number">1</span>] &lt;= w)
                        dp[i, w] = Math.Max(dp[i - <span class="number">1</span>, w], dp[i - <span class="number">1</span>, w - weights[i - <span class="number">1</span>]] + values[i - <span class="number">1</span>]);
                    <span class="keyword">else</span>
                        dp[i, w] = dp[i - <span class="number">1</span>, w];
                }
            }
            <span class="keyword">return</span> dp[n, capacity];
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblKnapsack" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Word Break</h4>
                    <p class="complexity">Time: O(n²) | Space: O(n)</p>
                    <asp:LinkButton ID="btnToggleWordBreak" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleWordBreak_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeWordBreak" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private bool</span> WordBreakHelper(<span class="keyword">string</span> s, <span class="type">List</span>&lt;<span class="keyword">string</span>&gt; wordDict)
        {
            <span class="type">HashSet</span>&lt;<span class="keyword">string</span>&gt; wordSet = <span class="keyword">new</span> <span class="type">HashSet</span>&lt;<span class="keyword">string</span>&gt;(wordDict);
            <span class="keyword">bool</span>[] dp = <span class="keyword">new bool</span>[s.Length + <span class="number">1</span>];
            dp[<span class="number">0</span>] = <span class="keyword">true</span>;
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">1</span>; i &lt;= s.Length; i++)
            {
                <span class="keyword">for</span> (<span class="keyword">int</span> j = <span class="number">0</span>; j &lt; i; j++)
                {
                    <span class="keyword">if</span> (dp[j] && wordSet.Contains(s.Substring(j, i - j)))
                    {
                        dp[i] = <span class="keyword">true</span>;
                        <span class="keyword">break</span>;
                    }
                }
            }
            <span class="keyword">return</span> dp[s.Length];
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblWordBreak" runat="server" CssClass="result-box" />
                </div>
            </div>
        </div>
        <!-- BINARY SEARCH -->
        <div class="category-section">
    <h2 class="category-title">🔍 BINARY SEARCH</h2>
    <div class="algorithm-grid">
        <div class="algorithm-card">
            <h4>Depth First Search</h4>
            <p class="complexity">Time: O(V+E) | Space: O(V)</p>
            <asp:LinkButton ID="btnToggleDFS" runat="server" 
                CssClass="toggle-code" 
                OnClick="btnToggleDFS_Click"
                Text="Show Code" />
            <asp:Panel ID="pnlCodeDFS" runat="server" Visible="false" CssClass="code-box">
                <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                <pre style="margin: 0;"><span class="keyword">public void</span> DFS(<span class="keyword">int</span> v, <span class="keyword">bool</span>[] visited, <span class="type">List</span>&lt;<span class="keyword">int</span>&gt; result)
{
    visited[v] = <span class="keyword">true</span>;
    result.Add(v);
    <span class="keyword">foreach</span> (<span class="keyword">int</span> neighbor <span class="keyword">in</span> adj[v])
    {
        <span class="keyword">if</span> (!visited[neighbor])
            DFS(neighbor, visited, result);
    }
}</pre>
            </asp:Panel>
            <asp:Label ID="lblDepthFirstSearch" runat="server" CssClass="result-box" />
        </div>

        <div class="algorithm-card">
            <h4>Linear Search</h4>
            <p class="complexity">Time: O(n) | Space: O(1)</p>
            <asp:LinkButton ID="btnToggleLinearSearch" runat="server" 
                CssClass="toggle-code" 
                OnClick="btnToggleLinearSearch_Click"
                Text="Show Code" />
            <asp:Panel ID="pnlCodeLinearSearch" runat="server" Visible="false" CssClass="code-box">
                <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                <pre style="margin: 0;"><span class="keyword">private int</span> LinearSearchHelper(<span class="keyword">int</span>[] arr, <span class="keyword">int</span> x)
{
    <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; arr.Length; i++)
    {
        <span class="keyword">if</span> (arr[i] == x)
            <span class="keyword">return</span> i;
    }
    <span class="keyword">return</span> -<span class="number">1</span>;
}</pre>
            </asp:Panel>
            <asp:Label ID="lblLinearSearch" runat="server" CssClass="result-box" />
        </div>

        <div class="algorithm-card">
            <h4>Find Min in Rotated Array</h4>
            <p class="complexity">Time: O(log n) | Space: O(1)</p>
            <asp:LinkButton ID="btnToggleFindMinRotated" runat="server" 
                CssClass="toggle-code" 
                OnClick="btnToggleFindMinRotated_Click"
                Text="Show Code" />
            <asp:Panel ID="pnlCodeFindMinRotated" runat="server" Visible="false" CssClass="code-box">
                <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                <pre style="margin: 0;"><span class="keyword">private int</span> FindMinHelper(<span class="keyword">int</span>[] nums)
{
    <span class="keyword">int</span> left = <span class="number">0</span>, right = nums.Length - <span class="number">1</span>;
    <span class="keyword">while</span> (left &lt; right)
    {
        <span class="keyword">int</span> mid = left + (right - left) / <span class="number">2</span>;
        <span class="keyword">if</span> (nums[mid] &gt; nums[right])
            left = mid + <span class="number">1</span>;
        <span class="keyword">else</span>
            right = mid;
    }
    <span class="keyword">return</span> nums[left];
}</pre>
            </asp:Panel>
            <asp:Label ID="lblFindMinInRotatedSortedArray" runat="server" CssClass="result-box" />
        </div>

        <div class="algorithm-card">
            <h4>Find Peak Element</h4>
            <p class="complexity">Time: O(log n) | Space: O(1)</p>
            <asp:LinkButton ID="btnToggleFindPeak" runat="server" 
                CssClass="toggle-code" 
                OnClick="btnToggleFindPeak_Click"
                Text="Show Code" />
            <asp:Panel ID="pnlCodeFindPeak" runat="server" Visible="false" CssClass="code-box">
                <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                <pre style="margin: 0;"><span class="keyword">private int</span> FindPeakHelper(<span class="keyword">int</span>[] nums)
{
    <span class="keyword">int</span> left = <span class="number">0</span>, right = nums.Length - <span class="number">1</span>;
    <span class="keyword">while</span> (left &lt; right)
    {
        <span class="keyword">int</span> mid = left + (right - left) / <span class="number">2</span>;
        <span class="keyword">if</span> (nums[mid] &lt; nums[mid + <span class="number">1</span>])
            left = mid + <span class="number">1</span>;
        <span class="keyword">else</span>
            right = mid;
    }
    <span class="keyword">return</span> left;
}</pre>
            </asp:Panel>
            <asp:Label ID="lblFindPeakElement" runat="server" CssClass="result-box" />
        </div>

        <div class="algorithm-card">
            <h4>Find First and Last Position</h4>
            <p class="complexity">Time: O(log n) | Space: O(1)</p>
            <asp:LinkButton ID="btnToggleFindFirstLast" runat="server" 
                CssClass="toggle-code" 
                OnClick="btnToggleFindFirstLast_Click"
                Text="Show Code" />
            <asp:Panel ID="pnlCodeFindFirstLast" runat="server" Visible="false" CssClass="code-box">
                <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                <pre style="margin: 0;"><span class="keyword">private int</span>[] FindFirstAndLastHelper(<span class="keyword">int</span>[] nums, <span class="keyword">int</span> target)
{
    <span class="keyword">int</span> first = FindBound(nums, target, <span class="keyword">true</span>);
    <span class="keyword">if</span> (first == -<span class="number">1</span>) <span class="keyword">return new int</span>[] { -<span class="number">1</span>, -<span class="number">1</span> };
    <span class="keyword">int</span> last = FindBound(nums, target, <span class="keyword">false</span>);
    <span class="keyword">return new int</span>[] { first, last };
}</pre>
            </asp:Panel>
            <asp:Label ID="lblFindFirstAndLastPosition" runat="server" CssClass="result-box" />
        </div>
    </div>
</div>
       <!-- BACKTRACKING -->
        <div class="category-section">
            <h2 class="category-title">🔄 BACKTRACKING</h2>
            <div class="algorithm-grid">
                <div class="algorithm-card">
                    <h4>Permutations</h4>
                    <p class="complexity">Time: O(n!) | Space: O(n!)</p>
                    <asp:LinkButton ID="btnTogglePermutations" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnTogglePermutations_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodePermutations" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private void</span> PermutationsHelper(<span class="keyword">int</span>[] nums, <span class="type">List</span>&lt;<span class="keyword">int</span>&gt; current, <span class="keyword">bool</span>[] used, <span class="type">List</span>&lt;<span class="type">IList</span>&lt;<span class="keyword">int</span>&gt;&gt; result)
        {
            <span class="keyword">if</span> (current.Count == nums.Length)
            {
                result.Add(<span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">int</span>&gt;(current));
                <span class="keyword">return</span>;
            }
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; nums.Length; i++)
            {
                <span class="keyword">if</span> (used[i]) <span class="keyword">continue</span>;
                used[i] = <span class="keyword">true</span>;
                current.Add(nums[i]);
                PermutationsHelper(nums, current, used, result);
                used[i] = <span class="keyword">false</span>;
                current.RemoveAt(current.Count - <span class="number">1</span>);
            }
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblPermutations" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Combination Sum</h4>
                    <p class="complexity">Time: O(2^n) | Space: O(n)</p>
                    <asp:LinkButton ID="btnToggleCombinationSum" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleCombinationSum_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeCombinationSum" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private void</span> CombinationSumHelper(<span class="keyword">int</span>[] candidates, <span class="keyword">int</span> target, <span class="keyword">int</span> start, <span class="type">List</span>&lt;<span class="keyword">int</span>&gt; current, <span class="type">List</span>&lt;<span class="type">IList</span>&lt;<span class="keyword">int</span>&gt;&gt; result)
        {
            <span class="keyword">if</span> (target == <span class="number">0</span>)
            {
                result.Add(<span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">int</span>&gt;(current));
                <span class="keyword">return</span>;
            }
            <span class="keyword">if</span> (target &lt; <span class="number">0</span>) <span class="keyword">return</span>;
            <span class="keyword">for</span> (<span class="keyword">int</span> i = start; i &lt; candidates.Length; i++)
            {
                current.Add(candidates[i]);
                CombinationSumHelper(candidates, target - candidates[i], i, current, result);
                current.RemoveAt(current.Count - <span class="number">1</span>);
            }
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblCombinationSum" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>N-Queens Problem</h4>
                    <p class="complexity">Time: O(n!) | Space: O(n²)</p>
                    <asp:LinkButton ID="btnToggleNQueens" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleNQueens_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeNQueens" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private void</span> NQueensHelper(<span class="keyword">char</span>[][] board, <span class="keyword">int</span> row, <span class="type">List</span>&lt;<span class="type">IList</span>&lt;<span class="keyword">string</span>&gt;&gt; result)
        {
            <span class="keyword">if</span> (row == board.Length)
            {
                result.Add(board.Select(r => <span class="keyword">new string</span>(r)).ToList());
                <span class="keyword">return</span>;
            }
            <span class="keyword">for</span> (<span class="keyword">int</span> col = <span class="number">0</span>; col &lt; board.Length; col++)
            {
                <span class="keyword">if</span> (IsSafe(board, row, col))
                {
                    board[row][col] = <span class="string">'Q'</span>;
                    NQueensHelper(board, row + <span class="number">1</span>, result);
                    board[row][col] = <span class="string">'.'</span>;
                }
            }
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblNQueens" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Subsets</h4>
                    <p class="complexity">Time: O(2^n) | Space: O(2^n)</p>
                    <asp:LinkButton ID="btnToggleSubsets" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleSubsets_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeSubsets" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private void</span> SubsetsHelper(<span class="keyword">int</span>[] nums, <span class="keyword">int</span> start, <span class="type">List</span>&lt;<span class="keyword">int</span>&gt; current, <span class="type">List</span>&lt;<span class="type">IList</span>&lt;<span class="keyword">int</span>&gt;&gt; result)
        {
            result.Add(<span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">int</span>&gt;(current));
            <span class="keyword">for</span> (<span class="keyword">int</span> i = start; i &lt; nums.Length; i++)
            {
                current.Add(nums[i]);
                SubsetsHelper(nums, i + <span class="number">1</span>, current, result);
                current.RemoveAt(current.Count - <span class="number">1</span>);
            }
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblSubsets" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Word Search</h4>
                    <p class="complexity">Time: O(m×n×4^L) | Space: O(m×n)</p>
                    <asp:LinkButton ID="btnToggleWordSearch" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleWordSearch_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeWordSearch" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private bool</span> WordSearchHelper(<span class="keyword">char</span>[][] board, <span class="keyword">string</span> word)
        {
            <span class="keyword">int</span> rows = board.Length;
            <span class="keyword">int</span> cols = board[<span class="number">0</span>].Length;
            <span class="keyword">bool</span>[,] visited = <span class="keyword">new bool</span>[rows, cols];
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; rows; i++)
            {
                <span class="keyword">for</span> (<span class="keyword">int</span> j = <span class="number">0</span>; j &lt; cols; j++)
                {
                    <span class="keyword">if</span> (DFS(board, word, <span class="number">0</span>, i, j, visited))
                        <span class="keyword">return true</span>;
                }
            }
            <span class="keyword">return false</span>;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblWordSearch" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Sudoku Solver</h4>
                    <p class="complexity">Time: O(9^m) | Space: O(1)</p>
                    <asp:LinkButton ID="btnToggleSudoku" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleSudoku_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeSudoku" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private bool</span> SudokuSolverHelper(<span class="keyword">char</span>[][] board)
        {
            <span class="keyword">for</span> (<span class="keyword">int</span> row = <span class="number">0</span>; row &lt; <span class="number">9</span>; row++)
            {
                <span class="keyword">for</span> (<span class="keyword">int</span> col = <span class="number">0</span>; col &lt; <span class="number">9</span>; col++)
                {
                    <span class="keyword">if</span> (board[row][col] == <span class="string">'.'</span>)
                    {
                        <span class="keyword">for</span> (<span class="keyword">char</span> num = <span class="string">'1'</span>; num &lt;= <span class="string">'9'</span>; num++)
                        {
                            <span class="keyword">if</span> (IsValid(board, row, col, num))
                            {
                                board[row][col] = num;
                                <span class="keyword">if</span> (SudokuSolverHelper(board))
                                    <span class="keyword">return true</span>;
                                board[row][col] = <span class="string">'.'</span>;
                            }
                        }
                        <span class="keyword">return false</span>;
                    }
                }
            }
            <span class="keyword">return true</span>;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblSudokuSolver" runat="server" CssClass="result-box" />
                </div>
            </div>
        </div>
        <!-- HEAPS & PRIORITY QUEUES -->
        <div class="category-section">
    <h2 class="category-title">⛰️ HEAPS & PRIORITY QUEUES</h2>
    <div class="algorithm-grid">
        <div class="algorithm-card">
            <h4>Kth Largest Element</h4>
            <p class="complexity">Time: O(n log n) | Space: O(1)</p>
            <asp:LinkButton ID="btnToggleKthLargest" runat="server" 
                CssClass="toggle-code" 
                OnClick="btnToggleKthLargest_Click"
                Text="Show Code" />
            <asp:Panel ID="pnlCodeKthLargest" runat="server" Visible="false" CssClass="code-box">
                <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                <pre style="margin: 0;"><span class="keyword">private int</span> KthLargestHelper(<span class="keyword">int</span>[] nums, <span class="keyword">int</span> k)
{
    Array.Sort(nums);
    <span class="keyword">return</span> nums[nums.Length - k];
}</pre>
            </asp:Panel>
            <asp:Label ID="lblKthLargestElement" runat="server" CssClass="result-box" />
        </div>

        <div class="algorithm-card">
            <h4>Top K Frequent Elements</h4>
            <p class="complexity">Time: O(n log k) | Space: O(n)</p>
            <asp:LinkButton ID="btnToggleTopKFrequent" runat="server" 
                CssClass="toggle-code" 
                OnClick="btnToggleTopKFrequent_Click"
                Text="Show Code" />
            <asp:Panel ID="pnlCodeTopKFrequent" runat="server" Visible="false" CssClass="code-box">
                <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                <pre style="margin: 0;"><span class="keyword">private int</span>[] TopKFrequentHelper(<span class="keyword">int</span>[] nums, <span class="keyword">int</span> k)
{
    <span class="type">Dictionary</span>&lt;<span class="keyword">int</span>, <span class="keyword">int</span>&gt; frequencyMap = <span class="keyword">new</span> <span class="type">Dictionary</span>&lt;<span class="keyword">int</span>, <span class="keyword">int</span>&gt;();
    <span class="keyword">foreach</span> (<span class="keyword">var</span> num <span class="keyword">in</span> nums)
    {
        <span class="keyword">if</span> (frequencyMap.ContainsKey(num))
            frequencyMap[num]++;
        <span class="keyword">else</span>
            frequencyMap[num] = <span class="number">1</span>;
    }
    <span class="keyword">return</span> frequencyMap.OrderByDescending(x => x.Value).Take(k).Select(x => x.Key).ToArray();
}</pre>
            </asp:Panel>
            <asp:Label ID="lblTopKFrequentElements" runat="server" CssClass="result-box" />
        </div>

        <div class="algorithm-card">
            <h4>Find Median from Data Stream</h4>
            <p class="complexity">Time: O(log n) | Space: O(n)</p>
            <asp:LinkButton ID="btnToggleMedianStream" runat="server" 
                CssClass="toggle-code" 
                OnClick="btnToggleMedianStream_Click"
                Text="Show Code" />
            <asp:Panel ID="pnlCodeMedianStream" runat="server" Visible="false" CssClass="code-box">
                <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                <pre style="margin: 0;"><span class="keyword">private void</span> AddNum(<span class="keyword">int</span> num)
{
    <span class="keyword">if</span> (lowers.Count == <span class="number">0</span> || num &lt; lowers.Max)
        lowers.Add(num);
    <span class="keyword">else</span>
        highers.Add(num);
    BalanceHeaps();
    count++;
}

<span class="keyword">private double</span> FindMedian()
{
    <span class="keyword">if</span> (lowers.Count &gt; highers.Count)
        <span class="keyword">return</span> lowers.Max;
    <span class="keyword">return</span> (lowers.Max + highers.Min) / <span class="number">2.0</span>;
}</pre>
            </asp:Panel>
            <asp:Label ID="lblFindMedianFromDataStream" runat="server" CssClass="result-box" />
        </div>
    </div>
</div>
        <!-- SORTING & SEARCHING -->
        <div class="category-section">
            <h2 class="category-title">🔢 SORTING & SEARCHING</h2>
            <div class="algorithm-grid">
                <div class="algorithm-card">
                    <h4>Bubble Sort</h4>
                    <p class="complexity">Time: O(n²) | Space: O(1)</p>
                    <asp:LinkButton ID="btnToggleBubbleSort" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleBubbleSort_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeBubbleSort" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">protected void</span> BubbleSort()
        {
            <span class="keyword">int</span>[] numbers = { <span class="number">64</span>, <span class="number">34</span>, <span class="number">25</span>, <span class="number">12</span>, <span class="number">22</span>, <span class="number">11</span>, <span class="number">90</span> };
            <span class="keyword">int</span> n = numbers.Length;
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; n - <span class="number">1</span>; i++)
            {
                <span class="keyword">for</span> (<span class="keyword">int</span> j = <span class="number">0</span>; j &lt; n - i - <span class="number">1</span>; j++)
                {
                    <span class="keyword">if</span> (numbers[j] &gt; numbers[j + <span class="number">1</span>])
                    {
                        <span class="keyword">int</span> temp = numbers[j];
                        numbers[j] = numbers[j + <span class="number">1</span>];
                        numbers[j + <span class="number">1</span>] = temp;
                    }
                }
            }
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblBubbleSort" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Factorial</h4>
                    <p class="complexity">Time: O(n) | Space: O(n)</p>
                    <asp:LinkButton ID="btnToggleFactorial" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleFactorial_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeFactorial" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private long</span> FactorialHelper(<span class="keyword">int</span> n)
        {
            <span class="keyword">if</span> (n &lt;= <span class="number">1</span>)
                <span class="keyword">return</span> <span class="number">1</span>;
            <span class="keyword">return</span> n * FactorialHelper(n - <span class="number">1</span>);
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblFactorial" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Quick Sort</h4>
                    <p class="complexity">Time: O(n log n) avg | Space: O(log n)</p>
                    <asp:LinkButton ID="btnToggleQuickSort" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleQuickSort_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeQuickSort" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private void</span> QuickSortHelper(<span class="keyword">int</span>[] arr, <span class="keyword">int</span> low, <span class="keyword">int</span> high)
        {
            <span class="keyword">if</span> (low &lt; high)
            {
                <span class="keyword">int</span> pi = Partition(arr, low, high);
                QuickSortHelper(arr, low, pi - <span class="number">1</span>);
                QuickSortHelper(arr, pi + <span class="number">1</span>, high);
            }
        }

        <span class="keyword">private int</span> Partition(<span class="keyword">int</span>[] arr, <span class="keyword">int</span> low, <span class="keyword">int</span> high)
        {
            <span class="keyword">int</span> pivot = arr[high];
            <span class="keyword">int</span> i = (low - <span class="number">1</span>);
            <span class="keyword">for</span> (<span class="keyword">int</span> j = low; j &lt; high; j++)
            {
                <span class="keyword">if</span> (arr[j] &lt; pivot)
                {
                    i++;
                    Swap(arr, i, j);
                }
            }
            Swap(arr, i + <span class="number">1</span>, high);
            <span class="keyword">return</span> i + <span class="number">1</span>;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblQuickSort" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Dijkstra's Algorithm</h4>
                    <p class="complexity">Time: O(V²) | Space: O(V)</p>
                    <asp:LinkButton ID="btnToggleDijkstra" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleDijkstra_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeDijkstra" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span>[] DijkstraHelper(<span class="keyword">int</span>[,] graph, <span class="keyword">int</span> src)
        {
            <span class="keyword">int</span> V = graph.GetLength(<span class="number">0</span>);
            <span class="keyword">int</span>[] dist = <span class="keyword">new int</span>[V];
            <span class="keyword">bool</span>[] sptSet = <span class="keyword">new bool</span>[V];
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; V; i++)
            {
                dist[i] = <span class="keyword">int</span>.MaxValue;
                sptSet[i] = <span class="keyword">false</span>;
            }
            dist[src] = <span class="number">0</span>;
            <span class="keyword">for</span> (<span class="keyword">int</span> count = <span class="number">0</span>; count &lt; V - <span class="number">1</span>; count++)
            {
                <span class="keyword">int</span> u = MinDistance(dist, sptSet);
                sptSet[u] = <span class="keyword">true</span>;
                <span class="comment">// Update distances...</span>
            }
            <span class="keyword">return</span> dist;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblDijkstrasAlgorithm" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Tower of Hanoi</h4>
                    <p class="complexity">Time: O(2^n) | Space: O(n)</p>
                    <asp:LinkButton ID="btnToggleTowerHanoi" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleTowerHanoi_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeTowerHanoi" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private void</span> TowerOfHanoiHelper(<span class="keyword">int</span> n, <span class="keyword">char</span> fromRod, <span class="keyword">char</span> toRod, <span class="keyword">char</span> auxRod, <span class="type">List</span>&lt;<span class="keyword">string</span>&gt; moves)
        {
            <span class="keyword">if</span> (n == <span class="number">1</span>)
            {
                moves.Add(<span class="string">"Move disk 1 from rod "</span> + fromRod + <span class="string">" to rod "</span> + toRod);
                <span class="keyword">return</span>;
            }
            TowerOfHanoiHelper(n - <span class="number">1</span>, fromRod, auxRod, toRod, moves);
            moves.Add(<span class="string">"Move disk "</span> + n + <span class="string">" from rod "</span> + fromRod + <span class="string">" to rod "</span> + toRod);
            TowerOfHanoiHelper(n - <span class="number">1</span>, auxRod, toRod, fromRod, moves);
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblTowerOfHanoi" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Bucket Sort</h4>
                    <p class="complexity">Time: O(n+k) | Space: O(n+k)</p>
                    <asp:LinkButton ID="btnToggleBucketSort" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleBucketSort_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeBucketSort" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">protected void</span> BucketSort()
        {
            <span class="keyword">double</span>[] arr = { <span class="number">0.78</span>, <span class="number">0.17</span>, <span class="number">0.39</span>, <span class="number">0.26</span>, <span class="number">0.72</span> };
            <span class="keyword">int</span> n = arr.Length;
            <span class="type">List</span>&lt;<span class="keyword">double</span>&gt;[] buckets = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">double</span>&gt;[n];
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; n; i++)
                buckets[i] = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">double</span>&gt;();
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; n; i++)
            {
                <span class="keyword">int</span> bucketIndex = (<span class="keyword">int</span>)(arr[i] * n);
                <span class="keyword">if</span> (bucketIndex == n) bucketIndex--;
                buckets[bucketIndex].Add(arr[i]);
            }
            <span class="comment">// Sort each bucket and concatenate</span>
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblBucketSort" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Counting Sort</h4>
                    <p class="complexity">Time: O(n+k) | Space: O(k)</p>
                    <asp:LinkButton ID="btnToggleCountingSort" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleCountingSort_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeCountingSort" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">protected void</span> CountingSort()
        {
            <span class="keyword">int</span>[] arr = { <span class="number">4</span>, <span class="number">2</span>, <span class="number">2</span>, <span class="number">8</span>, <span class="number">3</span>, <span class="number">3</span>, <span class="number">1</span> };
            <span class="keyword">int</span> max = arr.Max();
            <span class="keyword">int</span> min = arr.Min();
            <span class="keyword">int</span> range = max - min + <span class="number">1</span>;
            <span class="keyword">int</span>[] count = <span class="keyword">new int</span>[range];
            <span class="keyword">int</span>[] output = <span class="keyword">new int</span>[arr.Length];
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; arr.Length; i++)
                count[arr[i] - min]++;
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">1</span>; i &lt; count.Length; i++)
                count[i] += count[i - <span class="number">1</span>];
            <span class="comment">// Build output array</span>
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblCountingSort" runat="server" CssClass="result-box" />
                </div>
            </div>
        </div>
        <!-- BIT MANIPULATION -->
        <div class="category-section">
            <h2 class="category-title">🔧 BIT MANIPULATION</h2>
            <div class="algorithm-grid">
                <div class="algorithm-card">
                    <h4>Single Number (XOR)</h4>
                    <p class="complexity">Time: O(n) | Space: O(1)</p>
                    <asp:LinkButton ID="btnToggleSingleNumber" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleSingleNumber_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeSingleNumber" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> SingleNumberHelper(<span class="keyword">int</span>[] nums)
        {
            <span class="keyword">int</span> result = <span class="number">0</span>;
            <span class="keyword">foreach</span> (<span class="keyword">var</span> num <span class="keyword">in</span> nums)
            {
                result ^= num;
            }
            <span class="keyword">return</span> result;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblSingleNumber" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Hamming Weight</h4>
                    <p class="complexity">Time: O(log n) | Space: O(1)</p>
                    <asp:LinkButton ID="btnToggleHammingWeight" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleHammingWeight_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeHammingWeight" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> HammingWeightHelper(<span class="keyword">uint</span> n)
        {
            <span class="keyword">int</span> count = <span class="number">0</span>;
            <span class="keyword">while</span> (n != <span class="number">0</span>)
            {
                count += (<span class="keyword">int</span>)(n & <span class="number">1</span>);
                n >>= <span class="number">1</span>;
            }
            <span class="keyword">return</span> count;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblHammingWeight" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Power of Two</h4>
                    <p class="complexity">Time: O(1) | Space: O(1)</p>
                    <asp:LinkButton ID="btnTogglePowerOfTwo" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnTogglePowerOfTwo_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodePowerOfTwo" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private bool</span> PowerOfTwoHelper(<span class="keyword">int</span> n)
        {
            <span class="keyword">if</span> (n &lt;= <span class="number">0</span>) <span class="keyword">return false</span>;
            <span class="keyword">return</span> (n & (n - <span class="number">1</span>)) == <span class="number">0</span>;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblPowerOfTwo" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Reverse Bits</h4>
                    <p class="complexity">Time: O(1) | Space: O(1)</p>
                    <asp:LinkButton ID="btnToggleReverseBits" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleReverseBits_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeReverseBits" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private uint</span> ReverseBitsHelper(<span class="keyword">uint</span> n)
        {
            <span class="keyword">uint</span> result = <span class="number">0</span>;
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; <span class="number">32</span>; i++)
            {
                result <<= <span class="number">1</span>;
                result |= (n & <span class="number">1</span>);
                n >>= <span class="number">1</span>;
            }
            <span class="keyword">return</span> result;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblReverseBits" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Missing Number</h4>
                    <p class="complexity">Time: O(n) | Space: O(1)</p>
                    <asp:LinkButton ID="btnToggleMissingNumber" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleMissingNumber_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeMissingNumber" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> MissingNumberHelper(<span class="keyword">int</span>[] nums)
        {
            <span class="keyword">int</span> n = nums.Length;
            <span class="keyword">int</span> expectedSum = n * (n + <span class="number">1</span>) / <span class="number">2</span>;
            <span class="keyword">int</span> actualSum = nums.Sum();
            <span class="keyword">return</span> expectedSum - actualSum;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblMissingNumber" runat="server" CssClass="result-box" />
                </div>
            </div>
        </div>
        <!-- GREEDY ALGORITHMS -->
        <div class="category-section">
            <h2 class="category-title">🎯 GREEDY ALGORITHMS</h2>
            <div class="algorithm-grid">
                <div class="algorithm-card">
                    <h4>Jump Game</h4>
                    <p class="complexity">Time: O(n) | Space: O(1)</p>
                    <asp:LinkButton ID="btnToggleJumpGame" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleJumpGame_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeJumpGame" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private bool</span> JumpGameHelper(<span class="keyword">int</span>[] nums)
        {
            <span class="keyword">int</span> maxReach = <span class="number">0</span>;
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; nums.Length; i++)
            {
                <span class="keyword">if</span> (i &gt; maxReach) <span class="keyword">return false</span>;
                maxReach = Math.Max(maxReach, i + nums[i]);
            }
            <span class="keyword">return true</span>;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblJumpGame" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Gas Station</h4>
                    <p class="complexity">Time: O(n) | Space: O(1)</p>
                    <asp:LinkButton ID="btnToggleGasStation" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleGasStation_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeGasStation" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> GasStationHelper(<span class="keyword">int</span>[] gas, <span class="keyword">int</span>[] cost)
        {
            <span class="keyword">int</span> totalTank = <span class="number">0</span>, currTank = <span class="number">0</span>, startingStation = <span class="number">0</span>;
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; gas.Length; i++)
            {
                totalTank += gas[i] - cost[i];
                currTank += gas[i] - cost[i];
                <span class="keyword">if</span> (currTank &lt; <span class="number">0</span>)
                {
                    startingStation = i + <span class="number">1</span>;
                    currTank = <span class="number">0</span>;
                }
            }
            <span class="keyword">return</span> totalTank &gt;= <span class="number">0</span> ? startingStation : -<span class="number">1</span>;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblGasStation" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Candy</h4>
                    <p class="complexity">Time: O(n) | Space: O(n)</p>
                    <asp:LinkButton ID="btnToggleCandy" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleCandy_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeCandy" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> CandyHelper(<span class="keyword">int</span>[] ratings)
        {
            <span class="keyword">int</span> n = ratings.Length;
            <span class="keyword">int</span>[] candies = <span class="keyword">new int</span>[n];
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; n; i++)
                candies[i] = <span class="number">1</span>;
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">1</span>; i &lt; n; i++)
            {
                <span class="keyword">if</span> (ratings[i] &gt; ratings[i - <span class="number">1</span>])
                    candies[i] = candies[i - <span class="number">1</span>] + <span class="number">1</span>;
            }
            <span class="keyword">for</span> (<span class="keyword">int</span> i = n - <span class="number">2</span>; i &gt;= <span class="number">0</span>; i--)
            {
                <span class="keyword">if</span> (ratings[i] &gt; ratings[i + <span class="number">1</span>])
                    candies[i] = Math.Max(candies[i], candies[i + <span class="number">1</span>] + <span class="number">1</span>);
            }
            <span class="keyword">return</span> candies.Sum();
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblCandy" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Meeting Rooms II</h4>
                    <p class="complexity">Time: O(n log n) | Space: O(n)</p>
                    <asp:LinkButton ID="btnToggleMeetingRooms" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleMeetingRooms_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeMeetingRooms" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> MeetingRoomsIIHelper(<span class="keyword">int</span>[][] intervals)
        {
            <span class="keyword">if</span> (intervals.Length == <span class="number">0</span>) <span class="keyword">return</span> <span class="number">0</span>;
            Array.Sort(intervals, (a, b) => a[<span class="number">0</span>].CompareTo(b[<span class="number">0</span>]));
            <span class="type">List</span>&lt;<span class="keyword">int</span>&gt; endTimes = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">int</span>&gt;();
            endTimes.Add(intervals[<span class="number">0</span>][<span class="number">1</span>]);
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">1</span>; i &lt; intervals.Length; i++)
            {
                <span class="keyword">if</span> (intervals[i][<span class="number">0</span>] &gt;= endTimes.Min())
                {
                    endTimes.Remove(endTimes.Min());
                }
                endTimes.Add(intervals[i][<span class="number">1</span>]);
            }
            <span class="keyword">return</span> endTimes.Count;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblMeetingRoomsII" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Task Scheduler</h4>
                    <p class="complexity">Time: O(n) | Space: O(1)</p>
                    <asp:LinkButton ID="btnToggleTaskScheduler" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleTaskScheduler_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeTaskScheduler" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> TaskSchedulerHelper(<span class="keyword">char</span>[] tasks, <span class="keyword">int</span> n)
        {
            <span class="type">Dictionary</span>&lt;<span class="keyword">char</span>, <span class="keyword">int</span>&gt; taskCounts = <span class="keyword">new</span> <span class="type">Dictionary</span>&lt;<span class="keyword">char</span>, <span class="keyword">int</span>&gt;();
            <span class="keyword">foreach</span> (<span class="keyword">var</span> task <span class="keyword">in</span> tasks)
            {
                <span class="keyword">if</span> (taskCounts.ContainsKey(task))
                    taskCounts[task]++;
                <span class="keyword">else</span>
                    taskCounts[task] = <span class="number">1</span>;
            }
            <span class="keyword">int</span> maxCount = taskCounts.Values.Max();
            <span class="keyword">int</span> maxCountTasks = taskCounts.Values.Count(c => c == maxCount);
            <span class="keyword">int</span> intervals = (maxCount - <span class="number">1</span>) * (n + <span class="number">1</span>) + maxCountTasks;
            <span class="keyword">return</span> Math.Max(intervals, tasks.Length);
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblTaskScheduler" runat="server" CssClass="result-box" />
                </div>
            </div>
        </div>
        <!-- TRIE -->
        <div class="category-section">
            <h2 class="category-title">🌲 TRIE</h2>
            <div class="algorithm-grid">
                <div class="algorithm-card">
                    <h4>Implement Trie</h4>
                    <p class="complexity">Time: O(m) | Space: O(n×m)</p>
                    <asp:LinkButton ID="btnToggleImplementTrie" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleImplementTrie_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeImplementTrie" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">public class</span> <span class="type">Trie</span>
        {
            <span class="keyword">private</span> <span class="type">TrieNode</span> root;

            <span class="keyword">public</span> Trie()
            {
                root = <span class="keyword">new</span> <span class="type">TrieNode</span>();
            }

            <span class="keyword">public void</span> Insert(<span class="keyword">string</span> word)
            {
                <span class="type">TrieNode</span> node = root;
                <span class="keyword">foreach</span> (<span class="keyword">char</span> ch <span class="keyword">in</span> word)
                {
                    <span class="keyword">if</span> (!node.children.ContainsKey(ch))
                        node.children[ch] = <span class="keyword">new</span> <span class="type">TrieNode</span>();
                    node = node.children[ch];
                }
                node.isEndOfWord = <span class="keyword">true</span>;
            }

            <span class="keyword">public bool</span> Search(<span class="keyword">string</span> word)
            {
                <span class="type">TrieNode</span> node = root;
                <span class="keyword">foreach</span> (<span class="keyword">char</span> ch <span class="keyword">in</span> word)
                {
                    <span class="keyword">if</span> (!node.children.ContainsKey(ch))
                        <span class="keyword">return false</span>;
                    node = node.children[ch];
                }
                <span class="keyword">return</span> node.isEndOfWord;
            }

            <span class="keyword">public bool</span> StartsWith(<span class="keyword">string</span> prefix)
            {
                <span class="type">TrieNode</span> node = root;
                <span class="keyword">foreach</span> (<span class="keyword">char</span> ch <span class="keyword">in</span> prefix)
                {
                    <span class="keyword">if</span> (!node.children.ContainsKey(ch))
                        <span class="keyword">return false</span>;
                    node = node.children[ch];
                }
                <span class="keyword">return true</span>;
            }
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblImplementTrie" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Word Search II</h4>
                    <p class="complexity">Time: O(m×n×4^L) | Space: O(k)</p>
                    <asp:LinkButton ID="btnToggleWordSearchII" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleWordSearchII_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeWordSearchII" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private</span> <span class="type">List</span>&lt;<span class="keyword">string</span>&gt; WordSearchIIHelper(<span class="keyword">char</span>[][] board, <span class="keyword">string</span>[] words)
        {
            <span class="type">Trie</span> trie = <span class="keyword">new</span> <span class="type">Trie</span>();
            <span class="keyword">foreach</span> (<span class="keyword">var</span> word <span class="keyword">in</span> words)
                trie.Insert(word);
            <span class="type">HashSet</span>&lt;<span class="keyword">string</span>&gt; result = <span class="keyword">new</span> <span class="type">HashSet</span>&lt;<span class="keyword">string</span>&gt;();
            <span class="keyword">int</span> rows = board.Length;
            <span class="keyword">int</span> cols = board[<span class="number">0</span>].Length;
            <span class="keyword">bool</span>[,] visited = <span class="keyword">new bool</span>[rows, cols];
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; rows; i++)
            {
                <span class="keyword">for</span> (<span class="keyword">int</span> j = <span class="number">0</span>; j &lt; cols; j++)
                {
                    DFS(board, visited, <span class="string">""</span>, i, j, trie, result);
                }
            }
            <span class="keyword">return</span> result.ToList();
        }

        <span class="keyword">private void</span> DFS(<span class="keyword">char</span>[][] board, <span class="keyword">bool</span>[,] visited, <span class="keyword">string</span> current, <span class="keyword">int</span> row, <span class="keyword">int</span> col, <span class="type">Trie</span> trie, <span class="type">HashSet</span>&lt;<span class="keyword">string</span>&gt; result)
        {
            <span class="keyword">if</span> (row &lt; <span class="number">0</span> || col &lt; <span class="number">0</span> || row &gt;= board.Length || col &gt;= board[<span class="number">0</span>].Length || visited[row, col])
                <span class="keyword">return</span>;
            current += board[row][col];
            <span class="keyword">if</span> (!trie.StartsWith(current))
                <span class="keyword">return</span>;
            <span class="keyword">if</span> (trie.Search(current))
                result.Add(current);
            visited[row, col] = <span class="keyword">true</span>;
            DFS(board, visited, current, row + <span class="number">1</span>, col, trie, result);
            DFS(board, visited, current, row - <span class="number">1</span>, col, trie, result);
            DFS(board, visited, current, row, col + <span class="number">1</span>, trie, result);
            DFS(board, visited, current, row, col - <span class="number">1</span>, trie, result);
            visited[row, col] = <span class="keyword">false</span>;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblWordSearchII" runat="server" CssClass="result-box" />
                </div>
            </div>
        </div>
        <!-- UNION FIND -->
        <div class="category-section">
            <h2 class="category-title">🔗 UNION FIND (Disjoint Set)</h2>
            <div class="algorithm-grid">
                <div class="algorithm-card">
                    <h4>Number of Connected Components</h4>
                    <p class="complexity">Time: O(E×α(V)) | Space: O(V)</p>
                    <asp:LinkButton ID="btnToggleConnectedComponents" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleConnectedComponents_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeConnectedComponents" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> CountComponents(<span class="keyword">int</span> n, <span class="keyword">int</span>[][] edges)
        {
            <span class="keyword">int</span>[] parent = <span class="keyword">new int</span>[n];
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; n; i++)
                parent[i] = i;
            <span class="keyword">foreach</span> (<span class="keyword">var</span> edge <span class="keyword">in</span> edges)
            {
                Union(parent, edge[<span class="number">0</span>], edge[<span class="number">1</span>]);
            }
            <span class="type">HashSet</span>&lt;<span class="keyword">int</span>&gt; uniqueParents = <span class="keyword">new</span> <span class="type">HashSet</span>&lt;<span class="keyword">int</span>&gt;();
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; n; i++)
            {
                uniqueParents.Add(Find(parent, i));
            }
            <span class="keyword">return</span> uniqueParents.Count;
        }

        <span class="keyword">private int</span> Find(<span class="keyword">int</span>[] parent, <span class="keyword">int</span> i)
        {
            <span class="keyword">if</span> (parent[i] != i)
                parent[i] = Find(parent, parent[i]);
            <span class="keyword">return</span> parent[i];
        }

        <span class="keyword">private void</span> Union(<span class="keyword">int</span>[] parent, <span class="keyword">int</span> x, <span class="keyword">int</span> y)
        {
            <span class="keyword">int</span> rootX = Find(parent, x);
            <span class="keyword">int</span> rootY = Find(parent, y);
            <span class="keyword">if</span> (rootX != rootY)
                parent[rootY] = rootX;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblNumberOfConnectedComponents" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Redundant Connection</h4>
                    <p class="complexity">Time: O(E×α(V)) | Space: O(V)</p>
                    <asp:LinkButton ID="btnToggleRedundantConnection" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleRedundantConnection_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeRedundantConnection" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span>[] FindRedundantConnection(<span class="keyword">int</span>[][] edges)
        {
            <span class="keyword">int</span> n = edges.Length;
            <span class="keyword">int</span>[] parent = <span class="keyword">new int</span>[n + <span class="number">1</span>];
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">1</span>; i &lt;= n; i++)
                parent[i] = i;
            <span class="keyword">foreach</span> (<span class="keyword">var</span> edge <span class="keyword">in</span> edges)
            {
                <span class="keyword">int</span> u = edge[<span class="number">0</span>], v = edge[<span class="number">1</span>];
                <span class="keyword">if</span> (Find(parent, u) == Find(parent, v))
                    <span class="keyword">return</span> edge;
                Union(parent, u, v);
            }
            <span class="keyword">return new int</span>[<span class="number">0</span>];
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblRedundantConnection" runat="server" CssClass="result-box" />
                </div>

                <div class="algorithm-card">
                    <h4>Accounts Merge</h4>
                    <p class="complexity">Time: O(N×K×α(N)) | Space: O(N×K)</p>
                    <asp:LinkButton ID="btnToggleAccountsMerge" runat="server" 
                        CssClass="toggle-code" 
                        OnClick="btnToggleAccountsMerge_Click"
                        Text="Show Code" />
                    <asp:Panel ID="pnlCodeAccountsMerge" runat="server" Visible="false" CssClass="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private</span> <span class="type">IList</span>&lt;<span class="type">IList</span>&lt;<span class="keyword">string</span>&gt;&gt; AccountsMergeHelper(<span class="type">IList</span>&lt;<span class="type">IList</span>&lt;<span class="keyword">string</span>&gt;&gt; accounts)
        {
            <span class="type">Dictionary</span>&lt;<span class="keyword">string</span>, <span class="keyword">int</span>&gt; emailToId = <span class="keyword">new</span> <span class="type">Dictionary</span>&lt;<span class="keyword">string</span>, <span class="keyword">int</span>&gt;();
            <span class="type">Dictionary</span>&lt;<span class="keyword">int</span>, <span class="keyword">string</span>&gt; idToName = <span class="keyword">new</span> <span class="type">Dictionary</span>&lt;<span class="keyword">int</span>, <span class="keyword">string</span>&gt;();
            <span class="keyword">int</span> id = <span class="number">0</span>;
            <span class="keyword">foreach</span> (<span class="keyword">var</span> account <span class="keyword">in</span> accounts)
            {
                <span class="keyword">string</span> name = account[<span class="number">0</span>];
                <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">1</span>; i &lt; account.Count; i++)
                {
                    <span class="keyword">string</span> email = account[i];
                    <span class="keyword">if</span> (!emailToId.ContainsKey(email))
                    {
                        emailToId[email] = id;
                        idToName[id] = name;
                        id++;
                    }
                }
            }
            <span class="keyword">int</span>[] parent = <span class="keyword">new int</span>[id];
            <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">0</span>; i &lt; id; i++)
                parent[i] = i;
            <span class="keyword">foreach</span> (<span class="keyword">var</span> account <span class="keyword">in</span> accounts)
            {
                <span class="keyword">int</span> firstEmailId = emailToId[account[<span class="number">1</span>]];
                <span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">2</span>; i &lt; account.Count; i++)
                {
                    Union(parent, firstEmailId, emailToId[account[i]]);
                }
            }
            <span class="type">Dictionary</span>&lt;<span class="keyword">int</span>, <span class="type">List</span>&lt;<span class="keyword">string</span>&gt;&gt; components = <span class="keyword">new</span> <span class="type">Dictionary</span>&lt;<span class="keyword">int</span>, <span class="type">List</span>&lt;<span class="keyword">string</span>&gt;&gt;();
            <span class="keyword">foreach</span> (<span class="keyword">var</span> email <span class="keyword">in</span> emailToId.Keys)
            {
                <span class="keyword">int</span> rootId = Find(parent, emailToId[email]);
                <span class="keyword">if</span> (!components.ContainsKey(rootId))
                    components[rootId] = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">string</span>&gt;();
                components[rootId].Add(email);
            }
            <span class="type">IList</span>&lt;<span class="type">IList</span>&lt;<span class="keyword">string</span>&gt;&gt; result = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="type">IList</span>&lt;<span class="keyword">string</span>&gt;&gt;();
            <span class="keyword">foreach</span> (<span class="keyword">var</span> comp <span class="keyword">in</span> components)
            {
                comp.Value.Sort();
                <span class="type">List</span>&lt;<span class="keyword">string</span>&gt; mergedAccount = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">string</span>&gt; { idToName[comp.Key] };
                mergedAccount.AddRange(comp.Value);
                result.Add(mergedAccount);
            }
            <span class="keyword">return</span> result;
        }</pre>
                    </asp:Panel>
                    <asp:Label ID="lblAccountsMerge" runat="server" CssClass="result-box" />
                </div>
            </div>
        </div>

        </div>
    <script>
        function toggleCode(button) {
            const codeBox = button.nextElementSibling;
            if (codeBox.style.display === 'none') {
                codeBox.style.display = 'block';
                button.textContent = 'Hide Code';
                button.style.background = '#e74c3c';
            } else {
                codeBox.style.display = 'none';
                button.textContent = 'Show Code';
                button.style.background = '#3498db';
            }
        }

        function copyCode(button) {
            const codeBox = button.parentElement;
            const pre = codeBox.querySelector('pre');
            const textContent = pre.textContent || pre.innerText;

            navigator.clipboard.writeText(textContent).then(function () {
                button.textContent = 'Copied!';
                button.style.background = '#27ae60';
                setTimeout(function () {
                    button.textContent = 'Copy';
                    button.style.background = '#61afef';
                }, 2000);
            }).catch(function (err) {
                console.error('Error copying text: ', err);
            });
        }
    </script>
       </ContentTemplate>
    </asp:UpdatePanel>
</asp:Content>
