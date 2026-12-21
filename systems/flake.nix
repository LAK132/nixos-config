{
	inputs = {
		cahciua.url = ./cahciua;
		codingway.url = ./codingway;
		halmarut.url = ./halmarut;
		kicodora.url = ./kicodora;
		matoya.url = ./matoya;
		minfilia.url = ./minfilia;
		mylla.url = ./mylla;
		ryne.url = ./ryne;
		yshtola.url = ./yshtola;
	};

	outputs = inputs: builtins.removeAttrs inputs [ "self" ];
}
