package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.net.URLLoader;
	import flash.net.URLRequest;
	import flash.xml.XMLDocument;
	import flash.xml.XMLNode;
	import flash.display.Loader;
	import flash.display.StageDisplayState;
	import flash.display.StageScaleMode;
	import flash.display.StageAlign;
	import flash.geom.Point;
	import com.greensock.TweenNano;
	import flash.events.MouseEvent;
	import flash.events.KeyboardEvent;
	import flash.ui.Keyboard;
	import flash.ui.Mouse;
	import flash.system.Capabilities;
	import flash.display.LoaderInfo;
	import flash.display.Bitmap;
	import flash.utils.Timer;
	import flash.events.TimerEvent;
	
	public class Jti extends MovieClip {
		
		public var fondo:Loader=new Loader();
		public var secciones:MovieClip=new MovieClip();
		public var arraySecciones:Array=new Array();
		public var blanco:Blanco=new Blanco();
		public var ficha:MovieClip=new MovieClip();
		public var foto:MovieClip=new MovieClip();
		public var bcerrar:Loader=new Loader();
		
		public var seccionActiva:Seccion=null;
		public var seccionMostrada:Boolean=false;
		
		public var fotoPos:Point=new Point(0,0);
		public var textoPos:Point=new Point(0,0);
		public var textoTravel:Point=new Point(0,0);
		public var cerrarPos:Point=new Point(0,0);
		public var travelTime:Number=1;
		public var blancoAlpha:Number=0.75;
		
		public var esperaGeneral:Timer=new Timer(5000);
		public var esperaCorta:Timer=new Timer(1000);
		
		public function Jti() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, preinit);
		}
		
		public function preinit(e:Event=null) {
			// configurar display
			stage.scaleMode=StageScaleMode.SHOW_ALL; // StageScaleMode.EXACT_FIT;
			stage.align=StageAlign.TOP_LEFT;
			stage.displayState=StageDisplayState.FULL_SCREEN_INTERACTIVE;
			stage.addEventListener(KeyboardEvent.KEY_DOWN, tecla);
			
			// reset timers
			stage.addEventListener(MouseEvent.MOUSE_DOWN, resetTimers);
			stage.addEventListener(MouseEvent.MOUSE_MOVE, resetTimers);
			stage.addEventListener(MouseEvent.MOUSE_UP, resetTimers);
			stage.addEventListener(KeyboardEvent.KEY_DOWN, resetTimers);
			
			if (!Capabilities.isDebugger) Mouse.hide();
			
			fondo.contentLoaderInfo.addEventListener(Event.COMPLETE, allowSmooth);
			bcerrar.contentLoaderInfo.addEventListener(Event.COMPLETE, allowSmooth);
			
			var config:URLLoader=new URLLoader();
			config.addEventListener(Event.COMPLETE, parseConfig);
			config.load(new URLRequest("config.xml"));
		}
		
		public function allowSmooth(e:Event=null) {
			var li:LoaderInfo=(e.target as LoaderInfo);
			if (li!=null) {
				var b:Bitmap=(li.content as Bitmap);
				if (b!=null) b.smoothing=true;
			}
		}
		
		public function tecla(e:KeyboardEvent=null) {
			if (e.keyCode==Keyboard.ESCAPE) {
				stage.nativeWindow.close();
			}
		}
		
		public function parseConfig(e:Event=null) {
			var l:URLLoader=(e.target as URLLoader);
			var doc:XMLDocument=new XMLDocument(l.data);
			if (doc!=null) {
				var node:XMLNode=doc.firstChild;
				while (node!=null) {
					if (node.localName!=null) {
						trace(node.localName);
						if (node.localName.toLocaleLowerCase()=="fondo") {
							if (node.attributes.imagen!=null) fondo.load(new URLRequest(node.attributes.imagen));
						}
						if (node.localName.toLocaleLowerCase()=="cerrar") {
							if (node.attributes.imagen!=null) bcerrar.load(new URLRequest(node.attributes.imagen));
							if (!isNaN(Number(node.attributes.x))) cerrarPos.x=node.attributes.x;
							if (!isNaN(Number(node.attributes.y))) cerrarPos.y=node.attributes.y;
						}
						if (node.localName.toLocaleLowerCase()=="tiempos") {
							if (!isNaN(Number(node.attributes.inactividad))) esperaGeneral.delay=Number(node.attributes.inactividad)*1000;
							if (!isNaN(Number(node.attributes.seleccion))) esperaCorta.delay=Number(node.attributes.seleccion)*1000;
						}
						if (node.localName.toLocaleLowerCase()=="ficha") {
							if (!isNaN(Number(node.attributes.imgx))) fotoPos.x=node.attributes.imgx;
							if (!isNaN(Number(node.attributes.imgy))) fotoPos.y=node.attributes.imgy;
							if (!isNaN(Number(node.attributes.textx))) textoPos.x=node.attributes.textx;
							if (!isNaN(Number(node.attributes.texty))) textoPos.y=node.attributes.texty;
							if (!isNaN(Number(node.attributes.travelx))) textoTravel.x=node.attributes.travelx;
							if (!isNaN(Number(node.attributes.travely))) textoTravel.y=node.attributes.travely;
							if (!isNaN(Number(node.attributes.time))) travelTime=node.attributes.time;
						}
						if (node.localName.toLocaleLowerCase()=="seccion") {
							var sec:Seccion=new Seccion();
							this.addChild(sec);
							arraySecciones.push(sec);
							secciones.addChild(sec);
							if (!isNaN(Number(node.attributes.x))) sec.x=node.attributes.x;
							if (!isNaN(Number(node.attributes.y))) sec.y=node.attributes.y;
							var base:String=node.attributes.base;
							var over:String=node.attributes.over;
							var foto:String=node.attributes.foto;
							var texto:String=node.attributes.texto;
							sec.setParameters(base,over,foto,texto);
						}
					}
					node=node.nextSibling;
				}
			}
			init();
		}
		
		public function init(e:Event=null) {
			addChild(fondo);
			addChild(secciones);
			// populate secciones;
			addChild(blanco); blanco.visible=false;
			addChild(ficha);
			addChild(foto);
			addChild(bcerrar); bcerrar.visible=false;
			bcerrar.x=cerrarPos.x; bcerrar.y=cerrarPos.y;
			bcerrar.addEventListener(MouseEvent.CLICK, cerrarSeccion);
			
			// esperas
			esperaGeneral.addEventListener(TimerEvent.TIMER, esperaGeneralTimer);
			esperaCorta.addEventListener(TimerEvent.TIMER, esperaCortaTimer);
			esperaGeneral.start();
		}
		
		public function seleccionar(s:Seccion=null) {
			// loop over all Seccion
			for (var si:int=0;si<secciones.numChildren;si++) {
				var ss:Seccion=(secciones.getChildAt(si) as Seccion);
				if (ss!=null) ss.activate(ss==s); //&& ss!=s
			}
			esperaGeneral.reset();
			esperaGeneral.start();
			esperaCorta.stop();
		}
		
		public function lanzarSeccion(s:Seccion=null) {
			seleccionar(null);
			if (s!=null) {
				// lanzar seccion
				trace("lanzar");
				//blanco.visible=true;
				seccionActiva=s;
				// reset initial anim
				foto.visible=true;
				foto.removeChildren();
				foto.addChild(s.foto.content);
				ficha.visible=false;
				ficha.removeChildren();
				ficha.addChild(s.texto.content);
				foto.x=s.x; foto.y=s.y; foto.width=s.width; foto.height=s.height;
				blanco.alpha=0; blanco.visible=true;
				TweenNano.to(blanco,travelTime,{alpha:blancoAlpha});
				TweenNano.to(foto,travelTime,{x:fotoPos.x, y:fotoPos.y, scaleX:1, scaleY:1, onComplete:mostrarFicha});
			}
		}
		
		public function mostrarFicha() {
			ficha.x=textoPos.x-textoTravel.x;
			ficha.y=textoPos.y-textoTravel.y;
			ficha.alpha=0;
			ficha.visible=true;
			TweenNano.to(ficha,travelTime,{x:textoPos.x, y:textoPos.y, alpha:1, onComplete:finMostrarFicha});
		}
		
		public function finMostrarFicha() {
			bcerrar.visible=true;
			seccionMostrada=true;
		}
		
		public function cerrarSeccion(e:Event=null) {
			if (seccionMostrada) {
				bcerrar.visible=false;
				//blanco.visible=false;
				TweenNano.to(blanco,travelTime*0.75,{alpha:0, onComplete:finCerrarSeccion});
				//foto.visible=false;
				TweenNano.to(foto,travelTime*0.75,{x:foto.x+stage.stageWidth});
				//ficha.visible=false;
				TweenNano.to(ficha,travelTime*0.75,{x:ficha.x+stage.stageWidth});
				if (seccionActiva!=null) seccionActiva.activate(false);
				seccionActiva=null;
				seccionMostrada=false;
			}
		}
		
		public function finCerrarSeccion() {
			blanco.visible=false;
			foto.visible=false;
			ficha.visible=false;
		}
		
		// esperas
		public function esperaGeneralTimer(e:Event=null) {
			if (seccionMostrada && seccionActiva!=null) {
				// mucho tiempo viendo la seccion
				// cerrar secccion
				cerrarSeccion();
			} else {
				// mucho tiempo en panel inicial
				esperaGeneral.stop();
				// empezar a seleccionar al azar
				esperaCorta.reset();
				esperaCorta.start();
			}
		}
		public function esperaCortaTimer(e:Event=null) {
			do {
				var i:Number=Math.floor(Math.random()*arraySecciones.length);
				var s:Seccion=arraySecciones[i] as Seccion;
			} while (arraySecciones.length>1 && s.isSeleccted())
			seleccionar(s);
			esperaGeneral.stop();
			esperaCorta.reset();
			esperaCorta.start();
		}
		public function resetTimers(e:Event=null) {
			esperaGeneral.reset();
			esperaGeneral.start();
			esperaCorta.stop();
		}
		
	}
	
}
