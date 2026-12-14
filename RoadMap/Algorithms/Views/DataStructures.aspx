<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DataStructures.aspx.cs" Inherits="CodeRoadMap_WebForms.RoadMap.DemosFactory.Views.DataStructures" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .datastructures-container { max-width: 1200px; margin: 0 auto; padding: 20px; }
        .category-section { margin-bottom: 40px; background: #f8f9fa; border-radius: 8px; padding: 20px; }
        .category-title { color: #2c3e50; border-bottom: 3px solid #3498db; padding-bottom: 10px; margin-bottom: 20px; }
        .structure-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(350px, 1fr)); gap: 15px; }
        .structure-card { background: white; padding: 15px; border-radius: 6px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); transition: transform 0.2s; }
        .structure-card:hover { transform: translateY(-5px); box-shadow: 0 4px 8px rgba(0,0,0,0.15); }
        .structure-card h4 { color: #e74c3c; margin: 0 0 10px 0; font-size: 16px; }
        .result-box { background: #ecf0f1; padding: 10px; border-radius: 4px; font-family: monospace; font-size: 13px; margin-top: 10px; min-height: 50px; word-wrap: break-word; }
        .code-box { background: #282c34; color: #abb2bf; padding: 15px; border-radius: 4px; font-family: 'Courier New', monospace; font-size: 12px; margin-top: 10px; position: relative; overflow-x: auto; }
        .code-box .keyword { color: #c678dd; }
        .code-box .string { color: #98c379; }
        .code-box .number { color: #d19a66; }
        .code-box .comment { color: #5c6370; font-style: italic; }
        .code-box .type { color: #e5c07b; }
        .copy-btn { position: absolute; top: 10px; right: 10px; background: #61afef; color: white; border: none; padding: 5px 10px; border-radius: 3px; cursor: pointer; font-size: 11px; }
        .copy-btn:hover { background: #528bcc; }
        .icon { font-size: 24px; margin-right: 8px; }
        .description { font-size: 12px; color: #7f8c8d; margin: 5px 0; }
    </style>

    <div class="datastructures-container">
        <h1 style="text-align: center; color: #2c3e50; margin-bottom: 40px;">
            <b>Data Structures in C#</b>
        </h1>

        <!-- LINEAR DATA STRUCTURES -->
        <div class="category-section">
            <h2 class="category-title">📊 Linear Data Structures</h2>
            <div class="structure-grid">
                <div class="structure-card">
                    <h4><span class="icon">📦</span>Arrays</h4>
                    <p class="description">Fixed-size collection of elements</p>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">string</span>[] fruits = { <span class="string">"Apple"</span>, <span class="string">"Banana"</span>, <span class="string">"Cherry"</span> };
<span class="comment">// Access: fruits[0] = "Apple"</span></pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblArrays" runat="server" />
                    </div>
                </div>
                
                <div class="structure-card">
                    <h4><span class="icon">📝</span>Lists</h4>
                    <p class="description">Dynamic-size collection of elements</p>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="type">List</span>&lt;<span class="keyword">string</span>&gt; colors = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">string</span>&gt; 
{ 
    <span class="string">"Red"</span>, <span class="string">"Green"</span>, <span class="string">"Blue"</span> 
};
<span class="comment">// Can add/remove dynamically</span></pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblLists" runat="server" />
                    </div>
                </div>
                
                <div class="structure-card">
                    <h4><span class="icon">🔗</span>Linked Lists</h4>
                    <p class="description">Sequential collection with node pointers</p>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="type">LinkedList</span>&lt;<span class="keyword">string</span>&gt; linkedList = <span class="keyword">new</span> <span class="type">LinkedList</span>&lt;<span class="keyword">string</span>&gt;();
linkedList.AddLast(<span class="string">"Node 1"</span>);
linkedList.AddLast(<span class="string">"Node 2"</span>);
linkedList.AddLast(<span class="string">"Node 3"</span>);</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblLinkedLists" runat="server" />
                    </div>
                </div>
            </div>
        </div>

        <!-- KEY-VALUE STRUCTURES -->
        <div class="category-section">
            <h2 class="category-title">🔑 Key-Value Data Structures</h2>
            <div class="structure-grid">
                <div class="structure-card">
                    <h4><span class="icon">📚</span>Dictionaries</h4>
                    <p class="description">Key-value pair collection</p>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="type">Dictionary</span>&lt;<span class="keyword">int</span>, <span class="keyword">string</span>&gt; days = <span class="keyword">new</span> <span class="type">Dictionary</span>&lt;<span class="keyword">int</span>, <span class="keyword">string</span>&gt;
{
    { <span class="number">1</span>, <span class="string">"Monday"</span> },
    { <span class="number">2</span>, <span class="string">"Tuesday"</span> },
    { <span class="number">3</span>, <span class="string">"Wednesday"</span> }
};</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblDictionaries" runat="server" />
                    </div>
                </div>
                
                <div class="structure-card">
                    <h4><span class="icon">🎯</span>Hash Sets</h4>
                    <p class="description">Unique elements collection (no duplicates)</p>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="type">HashSet</span>&lt;<span class="keyword">string</span>&gt; hashSet = <span class="keyword">new</span> <span class="type">HashSet</span>&lt;<span class="keyword">string</span>&gt; 
{ 
    <span class="string">"A"</span>, <span class="string">"B"</span>, <span class="string">"C"</span>, <span class="string">"A"</span> 
};
<span class="comment">// 'A' duplicate is ignored</span></pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblHashSets" runat="server" />
                    </div>
                </div>
                
                <div class="structure-card">
                    <h4><span class="icon">📋</span>Sets</h4>
                    <p class="description">Mathematical set operations</p>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">var</span> set = <span class="keyword">new</span> <span class="type">HashSet</span>&lt;<span class="keyword">int</span>&gt; 
{ 
    <span class="number">1</span>, <span class="number">2</span>, <span class="number">3</span>, <span class="number">4</span>, <span class="number">5</span> 
};
<span class="comment">// Supports Union, Intersect, etc.</span></pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblSets" runat="server" />
                    </div>
                </div>
            </div>
        </div>

        <!-- QUEUE-BASED STRUCTURES -->
        <div class="category-section">
            <h2 class="category-title">⏭️ Queue & Stack Structures</h2>
            <div class="structure-grid">
                <div class="structure-card">
                    <h4><span class="icon">➡️</span>Queues</h4>
                    <p class="description">FIFO (First In, First Out)</p>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="type">Queue</span>&lt;<span class="keyword">string</span>&gt; queue = <span class="keyword">new</span> <span class="type">Queue</span>&lt;<span class="keyword">string</span>&gt;();
queue.Enqueue(<span class="string">"First"</span>);
queue.Enqueue(<span class="string">"Second"</span>);
queue.Enqueue(<span class="string">"Third"</span>);
<span class="comment">// Dequeue removes "First"</span></pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblQueues" runat="server" />
                    </div>
                </div>
                
                <div class="structure-card">
                    <h4><span class="icon">⬆️</span>Stacks</h4>
                    <p class="description">LIFO (Last In, First Out)</p>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="type">Stack</span>&lt;<span class="keyword">string</span>&gt; stack = <span class="keyword">new</span> <span class="type">Stack</span>&lt;<span class="keyword">string</span>&gt;();
stack.Push(<span class="string">"Bottom"</span>);
stack.Push(<span class="string">"Middle"</span>);
stack.Push(<span class="string">"Top"</span>);
<span class="comment">// Pop removes "Top"</span></pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblStacks" runat="server" />
                    </div>
                </div>
            </div>
        </div>

        <!-- HIERARCHICAL STRUCTURES -->
        <div class="category-section">
            <h2 class="category-title">🌳 Hierarchical Data Structures</h2>
            <div class="structure-grid">
                <div class="structure-card">
                    <h4><span class="icon">🌲</span>Trees</h4>
                    <p class="description">Hierarchical parent-child structure</p>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="comment">// Simple tree representation</span>
<span class="keyword">var</span> tree = <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">object</span>&gt;
{
    <span class="string">"Root"</span>,
    <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">object</span>&gt;
    {
        <span class="string">"Child 1"</span>,
        <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">object</span>&gt; 
        { <span class="string">"Grandchild 1.1"</span>, <span class="string">"Grandchild 1.2"</span> }
    }
};</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblTrees" runat="server" />
                    </div>
                </div>
                
                <div class="structure-card">
                    <h4><span class="icon">🕸️</span>Graphs</h4>
                    <p class="description">Network of connected nodes</p>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="comment">// Graph using adjacency list</span>
<span class="keyword">var</span> graph = <span class="keyword">new</span> <span class="type">Dictionary</span>&lt;<span class="keyword">string</span>, <span class="type">List</span>&lt;<span class="keyword">string</span>&gt;&gt;
{
    { <span class="string">"A"</span>, <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">string</span>&gt; { <span class="string">"B"</span>, <span class="string">"C"</span> } },
    { <span class="string">"B"</span>, <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">string</span>&gt; { <span class="string">"A"</span>, <span class="string">"D"</span> } },
    { <span class="string">"C"</span>, <span class="keyword">new</span> <span class="type">List</span>&lt;<span class="keyword">string</span>&gt; { <span class="string">"A"</span>, <span class="string">"D"</span> } }
};</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblGraphs" runat="server" />
                    </div>
                </div>
            </div>
        </div>

        <!-- COMPARISON TABLE -->
        <div class="category-section">
            <h2 class="category-title">📊 Comparison Overview</h2>
            <div style="background: white; padding: 15px; border-radius: 6px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); overflow-x: auto;">
                <table class="table table-striped table-hover">
                    <thead class="table-dark">
                        <tr>
                            <th>Structure</th>
                            <th>Access</th>
                            <th>Search</th>
                            <th>Insert</th>
                            <th>Delete</th>
                            <th>Use Case</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><strong>Array</strong></td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td><span style="color: #e67e22;">O(n)</span></td>
                            <td><span style="color: #e67e22;">O(n)</span></td>
                            <td><span style="color: #e67e22;">O(n)</span></td>
                            <td>Fixed-size sequential access</td>
                        </tr>
                        <tr>
                            <td><strong>List</strong></td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td><span style="color: #e67e22;">O(n)</span></td>
                            <td><span style="color: #27ae60;">O(1)*</span></td>
                            <td><span style="color: #e67e22;">O(n)</span></td>
                            <td>Dynamic-size sequential access</td>
                        </tr>
                        <tr>
                            <td><strong>LinkedList</strong></td>
                            <td><span style="color: #e67e22;">O(n)</span></td>
                            <td><span style="color: #e67e22;">O(n)</span></td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td>Frequent insertions/deletions</td>
                        </tr>
                        <tr>
                            <td><strong>Dictionary</strong></td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td>Key-value lookups</td>
                        </tr>
                        <tr>
                            <td><strong>HashSet</strong></td>
                            <td>-</td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td>Unique elements, fast lookups</td>
                        </tr>
                        <tr>
                            <td><strong>Queue</strong></td>
                            <td><span style="color: #e67e22;">O(n)</span></td>
                            <td><span style="color: #e67e22;">O(n)</span></td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td>FIFO operations</td>
                        </tr>
                        <tr>
                            <td><strong>Stack</strong></td>
                            <td><span style="color: #e67e22;">O(n)</span></td>
                            <td><span style="color: #e67e22;">O(n)</span></td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td><span style="color: #27ae60;">O(1)</span></td>
                            <td>LIFO operations</td>
                        </tr>
                    </tbody>
                </table>
                <p style="font-size: 12px; color: #7f8c8d; margin-top: 10px;">
                    <strong>Note:</strong> * amortized time complexity. Average case shown for hash-based structures.
                </p>
            </div>
        </div>
    </div>

    <script>
        function copyCode(button) {
            const codeBox = button.parentElement;
            const pre = codeBox.querySelector('pre');
            const textContent = pre.textContent || pre.innerText;
            
            navigator.clipboard.writeText(textContent).then(function() {
                button.textContent = 'Copied!';
                button.style.background = '#27ae60';
                setTimeout(function() {
                    button.textContent = 'Copy';
                    button.style.background = '#61afef';
                }, 2000);
            }).catch(function(err) {
                console.error('Error copying text: ', err);
            });
        }
    </script>
</asp:Content>