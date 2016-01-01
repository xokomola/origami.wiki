## Node transformation rules

Origami provides three high-level functions for building
transformations.

- Extractors are built from `xf:extract`
- Transformers are built from `xf:transform`
- Templates are built from `xf:template`

Each of these transformation functions use a sequence of node
transformation rules. Each of these node transformation rules declare
a mini pipeline for performing a specific node transformation. Each of
them play a similar role as a single template in XSLT.

A single node transformation rule can be created using one of a few
"combinator" functions.

- Rules that start with an XPath node selector are created using
  `xf:at`

- Other transformation rules are created using `xf:do` or `xf:each`

A rule is an array of items that are either

- An XPath expression string
- A node transformer function
- A node sequence

Each item that is not already a function will be converted into a node
transform function. An XPath string converts into a selector that will
apply the XPath expression to the nodes passed as an it's single
argument. A node sequence converts into a function that returns a copy
of the node sequence. A node transformer function does not need to be
converted and is either one of the built-in functions or a custom
function.

Here are a few examples:

~~~xquery
xf:at(['p'])
xf:at(['p', <para/>])
xf:at(['p', xf:rename('para')])
xf:do([xf:content(text { 'hello' }), xf:wrap(<div/>)])
xf:do([function($nodes) { for $li in $nodes/li return <li/> }]
xf:do([xf:wrap(<ul/>), xf:at(['item', xf:rename('li')]])
~~~

Most node transformers will have the very generic signature of

~~~xquery
function(item()*) as item()*
~~~

The main reason for this is that a node transformer rule should be
able to process streams of items and for example ignore those that it
cannot handle. This way the rules can form pipelines through which
items flow. Some node transformers

A node transformer can thus be described as a function that receives
one argument, a sequence of input nodes and produces a sequence of
output nodes.  Functions that, for example, take a single element and
produce a single element are therefore also compatible with the node
transformer signature.

Note that both `xf:at` and `xf:do` can also be used as they are also
(composite) node transformers.
