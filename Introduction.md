## Introduction to Origami

[Origami](https://github.com/xokomola/origami) is a templating library for XQuery 3.1 and the [BaseX](http://basex.org) XML database engine and [XPath](http://www.w3.org/TR/xpath-31)/[XQuery](http://www.w3.org/TR/xquery-31) 3.1 processor.

To get an idea of how Origami works the following sections provide an introduction to the library.

Topics:

- The Mu datastructure
- Templates as pure code
- Document builders
- Node transformers
- Template builders

## Mu, a micro XML data structure

An Origami template is a data structure built out of arrays and maps. XQuery 3.0 already introduced functions as data items and XQuery 3.1 introduces arrays and maps. Origami takes advantage of these new language features.

Mu is the name of the greek character "μ". The Mu data structure can represent the structure of XML documents (less some of it's features such as comments, processing instructions and namespaces). It's data model resembles the proposal for [Micro-XML](https://www.w3.org/community/microxml) so, you could call them a flavor of μ-XML.

With the Origami library you can:

- create Mu documents from XML or HTML
- extract nodes from XML or HTML documents
- attach node handlers (functions) to elements and attributes
- transform Mu documents or compose larger templates from smaller ones
- create HTML or XML from Mu documents

Although Origami primarily deals with Mu data structures these can also contain XML nodes. But the reverse is not true: XML nodes cannot contain Mu data structures. 

> If this were a game of rock-paper-scissors then Mu would be the paper and XML the rock.

Because of it's simplicity Mu documents are easy to write by hand. They are pure XQuery code. If you want to use Origami only for Mu then you have to learn about only two functions.


```
declare variable $xml := 
  <p>Hello, <span class="name">Origami</span>!</p>
```

We can convert this XML fragment to a Mu data structure using the `o:doc` function.

```
o:doc($xml)
```

This will return the following Mu data structure.

``` 
['p', 
    'Hello, ', 
    ['span', map { 'class': 'name' }, 'Origami'], 
    '!'
]
```

It's easy to work out how this data structure represents the former XML fragment. In essence, it returns a nested structure of arrays (the elements) with maps (for the attributes) and plain strings. Element names are also plain strings but they must occur in the first position of each array. Handlers (or function items) can be embedded too but they will be introduced later.

If you have such a data structure use the `o:xml` function to get back XML.

```
declare variable $mu := o:doc($xml);

o:xml($mu)
```

This will return an XML node structure identical to the original.

## Templates as code

Using Mu data structures we can easily turn a sequence of values into an HTML list.

```
declare function list($items) 
{
  ['ul', map { 'class': 'groceries' },
    for $item in $items
    return ['li', $item]
  ]
};

list(('Apples', 'Bananas', 'Pears'))
```

This returns

```
['ul', map { 'class': 'groceries' },
  ['li', 'Apples'],
  ['li', 'Bananas'],
  ['li', 'Pears']
]
```

Using the `o:xml` function we get the XML for this list.

```
o:xml(list(('Apples', 'Bananas', 'Pears')))
```

```
<ul class="groceries">
  <li>Apples</li>
  <li>Bananas</li>
  <li>Pears</li>
</ul>
```

This type of templating will feel very familiar to the developer as it uses little else then the XQuery language itself. Taking a generic data structure and folding it together with data into another generic data structure.

On the other hand this example may not show off the best abilities of Origami as it's just as easy as writing this.

```
declare function list($items) 
{
  <ul class='groceries'>{
    for $item in $items
    return <li>{ $item }</li>
  }</ul>
};

list(('Apples', 'Bananas', 'Pears'))
```

In a language like XQuery a lot of the infrastructure is geared towards queries on XML nodes. A lot of the power of XPath cannot be used for querying Mu data structures. However, it's easy to combine them.

This example shows that you can implement a familiar templating style using the Mu data structure. It makes your code read less like a weird blend between XML markup and code. It's also the style that is probably easiest to introduce in your code.

## Document builders

When reading external templating files you often need to extract specific nodes from them or remove some. Origami provides document builders to deal with this.

An extraction is defined using rules which resemble the Mu data structure. You can pass these rules to the `o:builder` function and pass the created builder object to the `o:doc` function as a second argument or you can let the `o:doc` function create this builder implicitly for you.

Conceptually this process can be described as follows.

- Initially the extraction process will start in removal mode.
- A rule can switch the extraction to start copying nodes selected by an XPath expression.
- Nested rules can choose if they want to switch to removing, or copying nodes.

This way you can declare powerful extraction processes that take from the input document only what you need. And, because these builder rules are just data structures, like Mu documents, you can generate them, compose and re-use them.

Assume you have the following input document.

```
declare variable $html :=
  <html>
    <body>
      <p>This is a table</p>
      <table>
        <tr class="odd" x="foo">
          <th>hello <b>world</b>!</th>
          <th>foobar</th>
        </tr>
        <tr class="even" y="bar">
          <td>bla <b>bla</b></td>
          <td>foobar</td>
        </tr>
      </table>
    </body>
  </html>;
```

Extract only the table as-is.

```
o:xml(o:doc($html, ['table']))
```

Take the table but remove all attributes by using a nested rule inside the `table` rule. This nested rule matches on all attributes and snips them (using `()`).

```
o:xml(o:doc($html, ['table', ['@*', ()]]))
```

Say, we want to extract all indidual cells but we also want to remove inline markup from these cells. I've added indentation to see the separate nested rules more clearly.

```
o:xml(
  o:apply(
    o:doc($html, 
      ['table',
        ['td|th', 
          ['*', o:unwrap()]
        ]
      ]
    )
  )
)
```

Here we get to the limit of what a normal extraction builder can do. We have to introduce a new concept (handlers) which is explained in more detail later.

Let's walk through this example. First all table nodes are copied, the first nested rule selects all cells. The next nested rule means: match all element nodes inside the cell. Each rule creates the context for it's nested rules to operate in.

But then when each element inside a cell is matched we cannot just snip it out of the tree as this would remove the text nodes inside it as well. So we provide a node transformer as a handler. We provide an `o:unwrap` handler. What this does is it removes the element surrounding the text.

We also had to add a new function `o:apply`. This function is needed to invoke the handlers in the Mu data structure. A limitation is that to unwrap further levels of nested inline markup we would have to apply even more tricks so I am not going to go there.

Note that currently Origami uses XPath/XSLT 1.0 to implement these builders. In a future version I intend to lift this restriction.

## Node transformers

When dealing with Mu data structures you need tools to, let's say, slice and dice them. Origami contains a collection of functions to deal with Mu documents and document fragments. Together with some of the new operators and functions introduced in XPath they can be used to build concise transformations on Mu data structures.

TBD

## Template builders

This style of templating is inspired by Clojure library named [Enlive](https://github.com/cgrand/enlive). Like Enlive Origami uses HTML files that are completely free of templating instructions.

Say you have an HTML file named `groceries.html` with the following contents.

```
<html>
  <head>
    <title>Template</title>
    <meta charset="UTF-8" />
    <link rel="stylesheet" type="text/css" href="base.css"></link>
  </head>
  <body>
    <ul class="groceries">
      <li>Item 1</li>
      <li>Item 2</li>
      <li>Item 3</li>
    </ul>
  </body>
</html>
```

We want to use this HTML as a template which involves:

1. Changing the title
2. Adding a CSS link in the header
3. Displaying a list of groceries

Earlier I used a builder to extract nodes from a document. Here I need to do more than just extracting nodes. I need to inject data into nodes, add nodes and remove nodes. Like earlier, the same `o:doc` function is used to prepare the template. Then the `o:apply` function is used to inject data into this template data structure.

I do not want to add code or foreign templating markup to the template. I want to use the HTML as-is. I have agreed with the designer to use a lightweight convention for class and id attributes and some structural markup that will remain constant. But other than that the designer can update the HTML without telling me.

Let's address the first task: **changing the title**.

```
declare variable $template := 
  o:doc(
    o:read-html('groceries.html'),
    ['html', 
      ['head',
        ['title', function($node, $data) { 
          $node => o:insert($data?title) 
        }]
      ]
    ]
  );

let $data := 
  map {
    'title': 'Shopping List',
    'css': 'shopping-list.css',
    'items': ('Apples', 'Bananas', 'Pears')
  }

return 
  o:xml(
    o:apply($template, $data)
  )
```

The `o:doc` function loads the HTML (using the `o:read-html` function) and then uses the builder rules to bind handlers (functions) to selected nodes. It returns the resulting Mu data structure with the handlers bound to, in this case, the `title` element.

Handlers receive two arguments. The current element node and the data passed into the template. The handler's body takes the node and inserts the page title (`$data?title`).

The data used for this example is modelled as a map. It could just as easily be an XML node (and maybe it should in a more realistic example). The map contains the title of the list, the name of an extra CSS file to load and a sequence of shopping items.

Finally the data is applied to the template. The result of this is a Mu data structure and to see it as XML we pass this result through the `o:xml` function.

Great, on to the next task: **adding a CSS link in the header**. I will only show the code for the current task. At the end I will show the full example and the final result.

```
declare variable $template := 
  o:doc(
    o:read-html('groceries.html'),
    ['html', 
      ['head',
        ['link[@rel="stylesheet"][last()]', function($node, $data) {
          let $link := $node => o:set-attr(map { 'href': $data?css })
          return
            $node => o:after($link)
        }]
      ]
    ]
  );
```

The `link` handler matches the last CSS link element and uses it to build a new node (`$link`) by setting the `href` attribute to the value of `$data?css`. Then this new link node is inserted after the current `$node` element.

Just one more thing to do: **Displaying a list of groceries**.

```
declare variable $template := 
  o:doc(
    o:read-html('groceries.html'),
    ['html', 
      ['ul[@class="groceries"]',
        ['li[1]', function($node, $data) {
          for $item in $data?items
          return
            $node => o:insert($item)
        }],
        ['li', ()]
      ]
    ]
  );
```

First find the list node (`ul[@class="groceries"]`) and in the list replicate the first list item for each item in the shopping list (`$data?items`). A second rule is necessary to get rid of the two other list items that are in the template.

We can now pass different data into the template and get a fully styled HTML page back.

This is the complete XQuery code for this example.

```
declare variable $template := 
  o:doc(
    o:read-html('groceries.html'),
    ['html', 
      ['head',
        ['title', function($node, $data) { 
          $node => o:insert($data?title) 
        }],
        ['link[@rel="stylesheet"][last()]', function($node, $data) {
          let $link := $node => o:set-attr(map { 'href': $data?css })
          return
            $node => o:after($link)
        }]
      ],
      ['ul[@class="groceries"]',
        ['li[1]', function($node, $data) {
          for $item in $data?items
          return
            $node => o:insert($item)
        }],
        ['li', ()]
      ]
    ]
  );

let $data := 
  map {
    'title': 'Shopping List',
    'css': 'shopping-list.css',
    'items': ('Apples', 'Bananas', 'Pears')
  }

return 
  o:xml(
    o:apply($template, $data)
  )
```

Running this code will give you the following.

```
<html>
  <head>
    <title>Shopping List</title>
    <meta charset="UTF-8"/>
    <link href="base.css" rel="stylesheet" type="text/css"/>
    <link href="shopping-list.css" rel="stylesheet" type="text/css"/>
  </head>
  <body>
    <ul class="groceries">
      <li>Apples</li>
      <li>Bananas</li>
      <li>Pears</li>
    </ul>
  </body>
</html>
```


## A note about performance

When you are keen on performance you might think that building and rendering templates using these builders will be quite slow (due to the XSLT stage). And you are right. If every time a page is requested the whole template is completely rebuild than that is pretty wasteful and not efficient.

However, this can be made faster (at least, I guess, in most XQuery engines). It's a matter of doing as much as possible in compile time instead of at run time or taking advantage of caching features of your XQuery engine.

In this case, for BaseX, the only thing I changed was this line:

Slow:

```
let $template := 
```

Fast:

```
declare variable $template := 
```

From inside the GUI (hoping that this is more similar to a running web server than running the query from the command-line).

`groceries-slow.xq`:

- Parsing: 16.23 ms
- Compiling: 9.93 ms
- Evaluating: 23.99 ms
- Printing: 0.02 ms
- Total Time: 50.18 ms

`groceries-fast.xq`:

- Parsing: 16.19 ms
- Compiling: 25.9 ms
- Evaluating: 2.69 ms
- Printing: 0.02 ms
- Total Time: 44.81 ms

The query plans show that the slow version re-builds the template for each query and thus spends a lot of time doing work that could be have been done only once.

If we add up the compilation and evaluation time the difference is insignificant. But if we look only at evaluation time the difference is dramatic. The fast version is almost 10 times faster (2.7ms versus 24ms). If the XQuery engine can cache the compiled query it will be a lot faster with subsequent queries.

Of course this is very informal and I would certainly advise you to experiment and verify this in a web application by looking at the page load times in order to make any claims about performance.

For some use cases the performance of the templates is insignificant compared to all other processing that is done. It all depends.





