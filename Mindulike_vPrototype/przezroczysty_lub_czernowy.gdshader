shader_type canvas_item;

uniform int ikona = 1;

void fragment(){
	vec4 normalny = texture(TEXTURE, UV);
	vec4 przezroczysty = vec4(normalny.r, normalny.g, normalny.b, normalny.a * 0.5);
	float szary = (0.299 * normalny.r) + (0.587 * normalny.g) + (0.114 * normalny.b);
	vec4 czernowy = vec4(szary, 0, 0, normalny.a * 0.5);
	
	if (ikona == 0)
	{
		COLOR = normalny;
	}
	else if (ikona == 1)
	{
		COLOR = przezroczysty;
	}
	else
	{
		COLOR = czernowy;
	}
}