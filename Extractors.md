## Selectors

To create a selector use the `xf:select` function and pass it a sequence of
selectors. Selectors are used to build up Extractor functions.

~~~xquery
declare variable $li := xf:select('li');
~~~

A selector is a function that when applied to a node sequence will return
the nodes selected by the XPath expression passed in as a string.

~~~xquery
$li(
  <ul>
    <li>item 1</li>
    <li>item 2</li>
  </ul>)

=> (
     <li>item 1</li>,
     <li>item 2</li>
   )
~~~

The string selector is converted into a selector function. It interpretes the
string as an XPath expression which will be applied to the current node and all
descendants. Note that this is different from XSLT. It makes it easier to select
nodes deeply hidden in HTML soup.

Each selector may be passed a sequence of selectors. This means that selectors
can be composed of other selectors.

A selector function has the following general signature:

~~~xquery
function (node()*) as node()*
~~~

This means you can pass any function that complies with this signature. The above
example could have been written as:

~~~xquery
declare variable $li := xf:select(
    function ($nodes) {
        $nodes//li
    });
~~~

Using a sequence of selectors builds a small pipeline with transformation
capabilities.

Two such selector functions are `xf:wrap` and `xf:unwrap`. Suppose we want
to change the returned `li` elements into `list-item` elements.

~~~xquery
declare variable $li := xf:select(('li', xf:unwrap(), xf:wrap(<list-item/>)))
~~~

This will remove the `li` element and wrap it's contents in `list-item`
elements.

~~~xquery
$li(
  <ul>
    <li>item 1</li>
    <li>item 2</li>
  </ul>)

=> (
     <list-item>item 1</list-item>,
     <list-item>item 2</list-item>
   )
~~~



## Extractors

To create an extractor use the `xf:extract` function and pass it a sequence of
selectors.

Selectors just return nodes but when combining several selectors you might get
duplicate nodes and they might be in a different order. The extractor function
will do some house-keeping by removing duplicate nodes, returning only the
outermost nodes and return them in document order.

~~~xquery
declare variable $xtract :=
  xf:extract((
    xf:select('li[@id="last"]'), 
    xf:select('li'),
    xf:select('li[@id="first"]')));
~~~

An extractor is a function with a single node sequence argument that returns
the selected nodes in document order with duplicates removed.

~~~xquery
$xtract(
  <ul>
    <li id="first">item 1</li>
    <li>item 2</li>
    <li id="last">item 3</li>
  </ul>)

=> (
     <li id="first">item 1</li>,
     <li>item 2</li>,
     <li id="last">item 3</li>
   )
~~~


## Parsing HTML

For convenience there are two functions for loading and parsing
HTML via BaseX's `html:parse` function.

To load HTML from the web use `xf:fetch-html` with a URL.

To load HTML from the filesystem use `xf:parse-html` with a path.



