<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Fundamentos.aspx.cs" Inherits="CodeRoadMap_WebForms.RoadMap.DemosFactory.Views.VariablesYTiposDeDatos" %>
<asp:Content ID="Variables" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .fundamentos-container { max-width: 1200px; margin: 0 auto; padding: 20px; }
        .category-section { margin-bottom: 40px; background: #f8f9fa; border-radius: 8px; padding: 20px; }
        .category-title { color: #2c3e50; border-bottom: 3px solid #3498db; padding-bottom: 10px; margin-bottom: 20px; }
        .concept-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(350px, 1fr)); gap: 15px; }
        .concept-card { background: white; padding: 15px; border-radius: 6px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        .concept-card h4 { color: #e74c3c; margin: 0 0 10px 0; font-size: 16px; }
        .result-box { background: #ecf0f1; padding: 10px; border-radius: 4px; font-family: monospace; font-size: 13px; margin-top: 10px; min-height: 50px; }
        .code-box { background: #282c34; color: #abb2bf; padding: 15px; border-radius: 4px; font-family: 'Courier New', monospace; font-size: 12px; margin-top: 10px; position: relative; overflow-x: auto; }
        .code-box .keyword { color: #c678dd; }
        .code-box .string { color: #98c379; }
        .code-box .number { color: #d19a66; }
        .code-box .comment { color: #5c6370; font-style: italic; }
        .copy-btn { position: absolute; top: 10px; right: 10px; background: #61afef; color: white; border: none; padding: 5px 10px; border-radius: 3px; cursor: pointer; font-size: 11px; }
        .copy-btn:hover { background: #528bcc; }
        .theory-section { background: white; padding: 15px; border-radius: 6px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        .theory-item { padding: 8px 0; border-bottom: 1px solid #ecf0f1; }
        .theory-item:last-child { border-bottom: none; }
        .keyword-highlight { color: #e74c3c; font-weight: bold; }
    </style>

    <div class="fundamentos-container">
        <h1 style="text-align: center; color: #2c3e50; margin-bottom: 40px;">
            <b>Foundations of C# and .NET</b>
        </h1>

        <!-- PRIMITIVE VARIABLES -->
        <div class="category-section">
            <h2 class="category-title">🔤 Primitive Variables and Types</h2>
            <div class="concept-grid">
                <div class="concept-card">
                    <h4>Integer (int)</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">int</span> IntVariable = <span class="number">10</span>;</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblInt" runat="server" />
                    </div>
                </div>

                <div class="concept-card">
                    <h4>String (string)</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">string</span> TextVariable = <span class="string">"Hello, World!"</span>;</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblString" runat="server" />
                    </div>
                </div>

                <div class="concept-card">
                    <h4>Boolean (bool)</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">bool</span> BoolVariable = <span class="keyword">true</span>;</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblBool" runat="server" />
                    </div>
                </div>

                <div class="concept-card">
                    <h4>Double (double)</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">double</span> DoubleVariable = <span class="number">20.5</span>;</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblDouble" runat="server" />
                    </div>
                </div>

                <div class="concept-card">
                    <h4>Character (char)</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">char</span> CharacterVariable = <span class="string">'A'</span>;</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblChar" runat="server" />
                    </div>
                </div>
            </div>
        </div>

        <!-- CONSTANTS AND VARIABLES -->
        <div class="category-section">
            <h2 class="category-title">📌 Constants and Variables</h2>
            <div class="concept-grid">
                <div class="concept-card">
                    <h4>Constant Integer</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">const int</span> DaysOfWeeks = <span class="number">7</span>;</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblDaysOfWeeks" runat="server" />
                    </div>
                </div>

                <div class="concept-card">
                    <h4>Constant String</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">const string</span> NamePortfolio = <span class="string">"Road Map in c# practice"</span>;</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblProjectName" runat="server" />
                    </div>
                </div>

                <div class="concept-card">
                    <h4>Private Variable</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">private int</span> Experience = <span class="number">5</span>;</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblExperience" runat="server" />
                    </div>
                </div>

                <div class="concept-card">
                    <h4>Protected Variable</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">protected string</span> NameOwner = <span class="string">"Brayan Adair Montaño Zamora"</span>;</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblNameOwner" runat="server" />
                    </div>
                </div>
            </div>
        </div>

        <!-- CONTROL STRUCTURES -->
        <div class="category-section">
            <h2 class="category-title">🔀 Control Structures</h2>
            <div class="concept-grid">
                <div class="concept-card">
                    <h4>If/Else Conditional</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">int</span> number = <span class="number">10</span>;
<span class="keyword">if</span> (number > <span class="number">5</span>)
{
    <span class="comment">// The number is greater than 5</span>
}
<span class="keyword">else</span>
{
    <span class="comment">// The number is 5 or less</span>
}</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblIfConditional" runat="server" />
                    </div>
                </div>

                <div class="concept-card">
                    <h4>Switch Case</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">string</span> day = <span class="string">"Tuesday"</span>;
<span class="keyword">switch</span> (day)
{
    <span class="keyword">case</span> <span class="string">"Monday"</span>:
        <span class="comment">// Monday code</span>
        <span class="keyword">break</span>;
    <span class="keyword">case</span> <span class="string">"Tuesday"</span>:
        <span class="comment">// Tuesday code</span>
        <span class="keyword">break</span>;
    <span class="keyword">default</span>:
        <span class="comment">// Default code</span>
        <span class="keyword">break</span>;
}</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblSwitchCase" runat="server" />
                    </div>
                </div>

                <div class="concept-card">
                    <h4>For Loop</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">for</span> (<span class="keyword">int</span> i = <span class="number">1</span>; i <= <span class="number">5</span>; i++)
{
    <span class="comment">// Loop from 1 to 5</span>
}</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblForLoop" runat="server" />
                    </div>
                </div>

                <div class="concept-card">
                    <h4>While Loop</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">int</span> count = <span class="number">1</span>;
<span class="keyword">while</span> (count <= <span class="number">5</span>)
{
    <span class="comment">// Loop while count <= 5</span>
    count++;
}</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblWhileLoop" runat="server" />
                    </div>
                </div>

                <div class="concept-card">
                    <h4>Do-While Loop</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">int</span> doCount = <span class="number">1</span>;
<span class="keyword">do</span>
{
    <span class="comment">// Execute at least once</span>
    doCount++;
} <span class="keyword">while</span> (doCount <= <span class="number">5</span>);</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblDoWhileLoop" runat="server" />
                    </div>
                </div>

                <div class="concept-card">
                    <h4>Foreach Loop</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">string</span>[] fruits = { <span class="string">"Apple"</span>, <span class="string">"Banana"</span>, <span class="string">"Cherry"</span> };
<span class="keyword">foreach</span> (<span class="keyword">string</span> fruit <span class="keyword">in</span> fruits)
{
    <span class="comment">// Process each fruit</span>
}</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblForeachLoop" runat="server" />
                    </div>
                </div>
            </div>
        </div>

        <!-- EXCEPTION HANDLING -->
        <div class="category-section">
            <h2 class="category-title">⚠️ Exception Handling</h2>
            <div class="concept-grid">
                <div class="concept-card">
                    <h4>Try-Catch-Finally</h4>
                    <div class="code-box">
                        <button class="copy-btn" onclick="copyCode(this)">Copy</button>
                        <pre style="margin: 0;"><span class="keyword">try</span>
{
    <span class="keyword">int</span> zero = <span class="number">0</span>;
    <span class="keyword">int</span> result = <span class="number">10</span> / zero;
}
<span class="keyword">catch</span> (DivideByZeroException ex)
{
    <span class="comment">// Handle division by zero</span>
}
<span class="keyword">catch</span> (Exception ex)
{
    <span class="comment">// Handle any other exception</span>
}
<span class="keyword">finally</span>
{
    <span class="comment">// Always executes</span>
}</pre>
                    </div>
                    <div class="result-box">
                        <strong>Output:</strong><br/>
                        <asp:Label ID="lblExceptionHandling" runat="server" />
                    </div>
                </div>
            </div>
        </div>

        <!-- THEORY SECTION -->
        <div class="category-section">
            <h2 class="category-title">📚 C# Keywords & Concepts</h2>
            <div class="theory-section">
                <div class="theory-item">
                    <span class="keyword-highlight">public</span> - Accessible from anywhere
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">private</span> - Accessible only within the class
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">protected</span> - Accessible within the class and its inheritors
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">internal</span> - Accessible only within the same project/assembly
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">static</span> - Belongs to the class, not to an object
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">virtual/override</span> - Used for inheritance and polymorphism
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">abstract</span> - Defines a class or method that must be implemented in a derived class
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">sealed</span> - Prevents a class from being inherited
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">readonly</span> - Defines a field that can only be assigned in the constructor or at declaration
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">const</span> - Defines a constant value that cannot be changed
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">using</span> - Used to import namespaces or define scope for object disposal
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">namespace</span> - Defines a namespace to organize classes and other types
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">class</span> - Defines a class
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">interface</span> - Defines a contract that classes can implement
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">struct</span> - Defines a value type that can contain data and methods
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">enum</span> - Defines a set of named constants
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">try/catch/finally</span> - Used to handle exceptions
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">if/else</span> - Used to make decisions based on conditions
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">switch</span> - Used to select among multiple options based on expression value
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">for</span> - Used to iterate a code block a specific number of times
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">while</span> - Used to iterate a code block while a condition is true
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">do/while</span> - Used to iterate a code block at least once and then while a condition is true
                </div>
                <div class="theory-item">
                    <span class="keyword-highlight">foreach</span> - Used to iterate over elements in a collection
                </div>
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