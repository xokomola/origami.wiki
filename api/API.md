Back: [[Home]]

## Modules

### <a name="d1e8"/>core.xqm (0.3)<br/>http://xokomola.com/xquery/origami

Origami templating.

> <a name="ix_d1e27" href="#d1e27">xf:fetch-html</a>, <a name="ix_d1e41" href="#d1e41">xf:parse-html</a>, <a name="ix_d1e55" href="#d1e55">xf:transform</a>, <a name="ix_d1e105" href="#d1e105">xf:extract</a>, <a name="ix_d1e144" href="#d1e144">xf:extract-inner</a>, <a name="ix_d1e158" href="#d1e158">xf:extract-outer</a>, <a name="ix_d1e172" href="#d1e172">xf:text</a>, <a name="ix_d1e180" href="#d1e180">xf:template</a>, <a name="ix_d1e203" href="#d1e203">xf:select</a>, <a name="ix_d1e220" href="#d1e220">xf:wrap</a>, <a name="ix_d1e256" href="#d1e256">xf:unwrap</a>, <a name="ix_d1e281" href="#d1e281">xf:copy-nodes</a>, <a name="ix_d1e305" href="#d1e305">xf:apply-nodes</a>, <a name="ix_d1e329" href="#d1e329">xf:apply</a>, <a name="ix_d1e346" href="#d1e346">xf:select-nodes</a>, <a name="ix_d1e370" href="#d1e370">xf:match-node</a>, <a name="ix_d1e394" href="#d1e394">xf:matches</a>, <a name="ix_d1e412" href="#d1e412">xf:xpath-matches</a>, <a name="ix_d1e431" href="#d1e431">xf:distinct-nodes</a>, <a name="ix_d1e452" href="#d1e452">xf:is-node-in-sequence</a>

See: <a href="https://github.com/xokomola/origami/blob/master/core.xqm">source</a>

## Functions

### core.xqm (0.3)<br/>http://xokomola.com/xquery/origami

####  <a name="d1e27" href="#ix_d1e27">xf:fetch-html</a>

~~~xquery
xf:fetch-html(
  $url as item()*)
  as document-node()
~~~

####  <a name="d1e41" href="#ix_d1e41">xf:parse-html</a>

~~~xquery
xf:parse-html(
  $path as item()*)
  as document-node()
~~~

####  <a name="d1e55" href="#ix_d1e55">xf:transform</a>

~~~xquery
xf:transform(
  $templates as map(*)*,
  $input as node()*)
  as node()*
~~~

Transforms input, using the specified templates.


~~~xquery
xf:transform(
  $templates as map(*)*)
  as function(node()*) as node()*
~~~

Returns a node transformation function.


~~~xquery
xf:transform() as item()*
~~~

Identity transformer.


####  <a name="d1e105" href="#ix_d1e105">xf:extract</a>

~~~xquery
xf:extract(
  $input as node()*,
  $selectors as function(*)*)
  as node()*
~~~

Extracts nodes from input, using the specified selectors.


~~~xquery
xf:extract(
  $selectors as function(*)*)
  as function(node()*) as node()*
~~~

Returns an extractor function that only returns selected nodes 
only outermost in document order and duplicates eleminated.

TODO: when running on 8.0 20141116.135016 or higher then
      xf:distinct-nodes() can be removed due to bugfix
      remove it after 8.0 is released.


####  <a name="d1e144" href="#ix_d1e144">xf:extract-inner</a>

~~~xquery
xf:extract-inner(
  $selectors as function(*)*)
  as function(node()*) as node()*
~~~

####  <a name="d1e158" href="#ix_d1e158">xf:extract-outer</a>

~~~xquery
xf:extract-outer(
  $selectors as function(*)*)
  as function(node()*) as node()*
~~~

####  <a name="d1e172" href="#ix_d1e172">xf:text</a>

~~~xquery
xf:text() as function(node()*) as node()*
~~~

####  <a name="d1e180" href="#ix_d1e180">xf:template</a>

~~~xquery
xf:template(
  $selector as item()*,
  $body as item()*)
  as map(*)?
~~~

Defines a template.

A template takes a selector string or function and
a node transformation function or the items to return as 
the template body.
Providing invalid matcher returns empty sequence.


####  <a name="d1e203" href="#ix_d1e203">xf:select</a>

~~~xquery
xf:select(
  $selectors as item()*)
  as function(node()*) as node()*
~~~

Compose a selector function from a sequence of selectors.
TODO: if only one selector then do not wrap in fold-left


####  <a name="d1e220" href="#ix_d1e220">xf:wrap</a>

~~~xquery
xf:wrap(
  $node as element())
  as function(*)
~~~

Wrap nodes in an element.


~~~xquery
xf:wrap(
  $node as element(),
  $nodes as node()*)
  as node()*
~~~

####  <a name="d1e256" href="#ix_d1e256">xf:unwrap</a>

~~~xquery
xf:unwrap() as function(*)
~~~

Removes the outer elements from nodes.


~~~xquery
xf:unwrap(
  $nodes as node()*)
  as node()*
~~~

####  <a name="d1e281" href="#ix_d1e281">xf:copy-nodes</a>

~~~xquery
%private
xf:copy-nodes(
  $nodes as node()*,
  $xform as map(*)*)
  as node()*
~~~

Copies nodes to output, and calls apply for
nodes that are wrapped inside <xf:apply>.


####  <a name="d1e305" href="#ix_d1e305">xf:apply-nodes</a>

~~~xquery
%private
xf:apply-nodes(
  $nodes as node()*,
  $xform as map(*)*)
  as node()*
~~~

Applies node transformations to nodes.


####  <a name="d1e329" href="#ix_d1e329">xf:apply</a>

~~~xquery
xf:apply(
  $nodes as node()*)
  as element(xf:apply)
~~~

Apply to be used from within templates.


####  <a name="d1e346" href="#ix_d1e346">xf:select-nodes</a>

~~~xquery
%private
xf:select-nodes(
  $nodes as node()*,
  $selectors as function(*)*)
  as node()*
~~~

Return matching nodes.


####  <a name="d1e370" href="#ix_d1e370">xf:match-node</a>

~~~xquery
%private
xf:match-node(
  $node as node(),
  $xform as map(*)*)
  as function(*)?
~~~

Find the first matching template for a node and return
it's node transformation function.


####  <a name="d1e394" href="#ix_d1e394">xf:matches</a>

~~~xquery
xf:matches(
  $selector as xs:string)
  as function(*)
~~~

Returns a function that returns true if the passed in node matches
the selector string.


####  <a name="d1e412" href="#ix_d1e412">xf:xpath-matches</a>

~~~xquery
%private
xf:xpath-matches(
  $selector as xs:string)
  as function(node()*) as node()*
~~~

Find matches for XPath expression string applied to passed in nodes and
all descendants.
It also sets up a helper function to enable proper checks on tokenized
(space-delimited) attribute values such as @class.


####  <a name="d1e431" href="#ix_d1e431">xf:distinct-nodes</a>

~~~xquery
%private
xf:distinct-nodes(
  $nodes as node()*)
  as node()*
~~~

Returns only distinct nodes.


See: [http://www.xqueryfunctions.com/xq/functx_distinct-nodes.html](http://www.xqueryfunctions.com/xq/functx_distinct-nodes.html).

####  <a name="d1e452" href="#ix_d1e452">xf:is-node-in-sequence</a>

~~~xquery
%private
xf:is-node-in-sequence(
  $node as node()?,
  $seq as node()*)
  as xs:boolean
~~~

Is node defined in seq?


See: [http://www.xqueryfunctions.com/xq/functx_is-node-in-sequence.html](http://www.xqueryfunctions.com/xq/functx_is-node-in-sequence.html).



