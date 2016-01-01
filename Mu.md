## Mu documents

Origami manipulates documents that are based on arrays and maps. Mu
documents are a flavor of Micro-XML. Mu is the name of a letter in the
Greek alphabet: μ.

This page only introduces the Mu data structure. It doesn't provide
much detail about how to use Origami to transform and build templates
with it.

### Mu and XML compared

The Mu data structure can easily explained with a few examples.

Given the following XML fragment:

~~~~html
<p>Hello, <i class="name">World</i>!</p>
~~~~

In XQuery code you can write it like:

~~~~xquery
['p', 'Hello, ', ['i', map { 'class': 'name' }, 'World'], '!']]
~~~~

An element consists of an array. The element name is the first item of
the array. The attributes of an element are written as a map. Text
content is written as a string. Note that the attribute map is not
required. This makes it easier to write Mu by hand.

An empty element:

~~~~html
<p/>
~~~~

~~~~xquery
['p']
~~~~

An empty element with attributes:

~~~~html
<img src="origami.jpg" alt="Origami"/>
~~~~

~~~~xquery
['img', map { 'src': 'origami.jpg', 'alt': 'Origami'}]
~~~~

Mu does not support comments, processing instructions or
namespaces. Names are plain strings but Origami gives you tools to
deal with the translation of XML names to strings and vice versa.

Mu documents can be embedded and manipulated in XQuery because they
are plain data structures.

Origami is a library for transforming Mu data structures.

### Why Mu?

You may ask what the benefits are. Mu documents are not XML and thus
some of the power of XQuery and XPath is lost by using them.

True, you cannot query Mu data structures with the same XPath
expressions that are used on XML nodes. You also cannot store them,
as-is, on the filesystem or in an XML database.

Let's not linger on the downsides and instead look at what is gained.

Mu data structures and Origami templating code still uses regular
XQuery code and works just fine with XML. Also, Origami is a
templating library and, as any other templating library, it is applied
only in some parts of your code.

But more importantly, being a native data structure, it can contain
other items such as anonymous functions.

~~~~xquery
['p', 'Hello, ', 
    ['i', 
        function($node, $data) { $data }
    ],
    '!'
]
~~~~

The above Mu data structure contains an anonymous function, a *node
handler*. In rest this function is just a piece of the data
structure. To make it do something we need to *apply* some data to
it. Note that a handler always takes two arguments, the first is the
Mu node in which the handler appears and the second is the data passed
into the mu structure using `o:apply`.

~~~~xquery
o:apply($mu, 'Origami')
~~~~

~~~~xquery
['p', 'Hello, ', ['i', 'Origami'], '!']
~~~~

The Mu fragment with the handler can be composed with other Mu
fragments. Origami provides the tools to solve templating problems
using Mu data structures.

### Creating Mu documents

Mu is so simple that it becomes part of XQuery code. No further help
needed. It's easy to create functions that construct Mu nodes.

~~~~xquery
declare function my:hello($name)
{
    ['p', 'Hello, ', $name, '!']
}
~~~~

Given some XML node structure use `o:doc` to construct the Mu
document.

~~~~xquery
o:doc(<p>Hello, World!</p>)
~~~~

This returns

~~~~xquery
['p', 'Hello, World!']
~~~~

Using the `o:doc` function has the advantage that some wellformedness
checking is done which you do not get with hand-written Mu structures.

Note that this function can also be used with Mu structures as input
in order to get the same benefits.

This simple usage of `o:doc` just scratches the surface of what this
function can do as it is also the key function for building Origami
templates. But this will be explained elsewhere.

### Converting a Mu document to XML

At some point you want to create XML from a Mu data structure. To
write it to disk, store it in a database or to return it to a web
service client or browser.

Use the `o:xml` function to construct XML nodes from Mu.

~~~~xquery
o:xml(['p', 'Hello, World!'])
~~~~

This returns

~~~~xquery
<p>Hello World!</p>
~~~~
















