require "./spec_helper"

describe Ara3994 do
  it "calculates the deterministic demo" do
    r = Ara3994.demo
    r[0].should be_close(1093.8069, 0.01)
    r[1].should be_close(93.8069, 0.01)
    r[2].should be_close(120.0, 0.01)
    r[3].should be_close(1090.0, 0.01)
  end

  it "matches a hand-checked financial case" do
    # compound 1000*1.02^12=1268.24; interest 268.24; fees 10*12=120; simple 1000*(1+0.02*12)=1240
    r = Ara3994.calculate(1000.0, 2.0, 12.0, 10.0, 1)
    r[0].should be_close(1268.2418, 0.01)
    r[1].should be_close(268.2418, 0.01)
    r[2].should be_close(120.0, 0.01)
    r[3].should be_close(1240.0, 0.01)
  end

  it "is educational: no advice, no bank connection, local export/import" do
    page = Ara3994::PAGE
    page.should contain("no personalized financial advice")
    page.should contain("sem recomendação financeira personalizada")
    page.should contain("sin recomendación financiera personalizada")
    page.should contain(%(id="expbtn"))
    page.should contain(%(id="impfile"))
    File.read("README.md").should contain("no personalized financial advice")
    File.read("README.pt-BR.md").should contain("sem recomendação financeira personalizada")
    File.read("README.es.md").should contain("sin recomendación financiera personalizada")
  end

  it "applies the variant factor" do
    Ara3994.calculate(1000.0, 0.75, 12.0, 10.0, 3)[0].should be_close(1138.5955, 0.01)
  end

  it "rejects negative inputs and bad variants" do
    expect_raises(ArgumentError) { Ara3994.calculate(-1.0, 1.0, 1.0, 1.0) }
    expect_raises(ArgumentError) { Ara3994.calculate(1.0, 1.0, 1.0, 1.0, 9) }
  end

  it "serves a trilingual page (EN default, PT, ES) with a saved preference" do
    page = Ara3994::PAGE
    page.should contain(%("en"))
    page.should contain(%("pt"))
    page.should contain(%("es"))
    page.should contain("localStorage")
    page.should contain("data-lang=\"pt\"")
    page.should contain("data-lang=\"es\"")
    page.should contain(Ara3994::NAME_PT)
    page.should contain(Ara3994::NAME_ES)
  end

  it "ships three linked READMEs" do
    File.read("README.md").should contain("README.pt-BR.md")
    File.read("README.md").should contain("README.es.md")
    File.exists?("README.pt-BR.md").should be_true
    File.exists?("README.es.md").should be_true
  end

  it "is an accessibility example: skip link, visible focus, aria-live, reduced motion, alt text" do
    page = Ara3994::PAGE
    page.should contain(%(class="skip"))
    page.should contain(":focus-visible")
    page.should contain(%(aria-live="polite"))
    page.should contain("prefers-reduced-motion")
    page.should contain(%(role="img"))
    File.read("README.md").should contain("![demo](assets/demo.gif)")
    File.read("README.md").should contain(%(alt="))
  end

  it "renders a deterministic chart" do
    Ara3994.grafico_svg.should eq(Ara3994.grafico_svg)
    Ara3994.grafico_svg.should contain("<svg")
  end
end
