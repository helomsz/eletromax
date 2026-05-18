from contextlib import asynccontextmanager
from fastapi import FastAPI, HTTPException, Depends, Query
from fastapi.middleware.cors import CORSMiddleware
from sqlalchemy import create_engine, Column, Integer, String, Float, Boolean, Text, DateTime
from sqlalchemy.orm import sessionmaker, Session, DeclarativeBase
from pydantic import BaseModel, Field
from typing import Optional, List
from datetime import datetime
import os
import uvicorn

DATABASE_URL = os.getenv("DATABASE_URL", "sqlite:///./eletrodomesticos.db")
engine = create_engine(DATABASE_URL, connect_args={"check_same_thread": False})
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)

class Base(DeclarativeBase):
    pass


class ProductModel(Base):
    __tablename__ = "products"
    id = Column(Integer, primary_key=True, index=True)
    name = Column(String(200), nullable=False)
    description = Column(Text, nullable=True)
    category = Column(String(100), nullable=False)
    brand = Column(String(100), nullable=False)
    price = Column(Float, nullable=False)
    original_price = Column(Float, nullable=True)
    image_url = Column(String(500), nullable=True)
    rating = Column(Float, default=0.0)
    review_count = Column(Integer, default=0)
    in_stock = Column(Boolean, default=True)
    created_at = Column(DateTime, default=datetime.utcnow)


class PromotionModel(Base):
    __tablename__ = "promotions"
    id = Column(Integer, primary_key=True, index=True)
    title = Column(String(200), nullable=False)
    description = Column(Text, nullable=True)
    discount_percent = Column(Integer, nullable=False)
    category = Column(String(100), nullable=True)
    banner_color = Column(String(20), default="#1565C0")
    active = Column(Boolean, default=True)
    expires_at = Column(String(50), nullable=True)


# cria as tabelas automaticamente
Base.metadata.create_all(bind=engine)

class ProductBase(BaseModel):
    name: str
    description: Optional[str] = None
    category: str
    brand: str
    price: float = Field(gt=0, description="Preço deve ser maior que zero")
    original_price: Optional[float] = Field(default=None, gt=0)
    image_url: Optional[str] = None
    rating: Optional[float] = Field(default=0.0, ge=0.0, le=5.0)
    review_count: Optional[int] = Field(default=0, ge=0)
    in_stock: Optional[bool] = True


class ProductCreate(ProductBase):
    pass


class ProductUpdate(BaseModel):
    name: Optional[str] = None
    description: Optional[str] = None
    category: Optional[str] = None
    brand: Optional[str] = None
    price: Optional[float] = None
    original_price: Optional[float] = None
    image_url: Optional[str] = None
    rating: Optional[float] = None
    review_count: Optional[int] = None
    in_stock: Optional[bool] = None


class ProductResponse(ProductBase):
    id: int
    created_at: datetime

    class Config:
        from_attributes = True


class PromotionBase(BaseModel):
    title: str
    description: Optional[str] = None
    discount_percent: int = Field(ge=0, le=100, description="Desconto entre 0 e 100")
    category: Optional[str] = None
    banner_color: Optional[str] = "#1565C0"
    active: Optional[bool] = True
    expires_at: Optional[str] = None


class PromotionResponse(PromotionBase):
    id: int

    class Config:
        from_attributes = True


@asynccontextmanager
async def lifespan(app: FastAPI):
    db = SessionLocal()
    seed_database(db)
    db.close()
    yield


app = FastAPI(
    title="EletroMax API",
    description="API para app de eletrodomésticos — SENAI PPDM SA2",
    version="1.0.0",
    lifespan=lifespan,
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()


def seed_database(db: Session):
    # evita duplicar os dados iniciais
    if db.query(ProductModel).count() > 0:
        return

    products = [
        ProductModel(name="Smart TV 55\" 4K Samsung", description="Televisão 4K com HDR, Wi-Fi integrado e sistema Tizen. Ideal para sua sala.", category="Televisão", brand="Samsung", price=2899.90, original_price=3499.90, image_url="https://fujiokadistribuidor.vteximg.com.br/arquivos/ids/210439", rating=4.8, review_count=324, in_stock=True),
        ProductModel(name="Geladeira Frost Free Brastemp 400L", description="Geladeira duplex frost free com controle de temperatura independente.", category="Refrigeração", brand="Brastemp", price=3199.00, original_price=3799.00, image_url="https://brastemp.vtexassets.com/arquivos/ids/262163/01-Brastemp_Geladeira_BRM54JK_Imagem_Frontal_1.jpg?v=638949348803330000", rating=4.7, review_count=211, in_stock=True),
        ProductModel(name="Máquina de Lavar Electrolux 12kg", description="Lava e centrifuga com 12 programas de lavagem e tecnologia Jet&Clean.", category="Lavanderia", brand="Electrolux", price=1899.90, original_price=2299.00, image_url="https://electrolux.vtexassets.com/arquivos/ids/289071/Washmachine_LSB12_Front_Electrolux_Portuguese-1000x1000.jpg?v=639053252522570000", rating=4.6, review_count=187, in_stock=True),
        ProductModel(name="Micro-ondas Consul 32L", description="Micro-ondas com função grill, timer digital e 10 níveis de potência.", category="Cozinha", brand="Consul", price=649.90, original_price=799.90, image_url="https://m.media-amazon.com/images/I/41UqAxOTRwL.jpg", rating=4.4, review_count=95, in_stock=True),
        ProductModel(name="Ar Condicionado Split LG 12000 BTU", description="Split inverter com controle pelo smartphone, filtro antialérgico e econômico.", category="Climatização", brand="LG", price=2199.00, original_price=2699.00, image_url="https://lojaibyte.vteximg.com.br/arquivos/ids/423985-1200-1200/ar-condicionado-inverter-12000-btus-lg-dual-compact-ai-frio-220v-001-min.jpg?v=638424043658370000", rating=4.9, review_count=412, in_stock=True),
        ProductModel(name="Fogão 5 bocas Brastemp", description="Fogão de piso com acendimento automático, grades de ferro fundido e mesa de vidro.", category="Cozinha", brand="Brastemp", price=1499.90, original_price=1899.90, image_url="https://brastemp.vtexassets.com/arquivos/ids/264296/02_Brastemp_Fogao_BFS5VCE_Imagem_3_4_Carrossel_3_4.jpg?v=638974448098600000", rating=4.5, review_count=143, in_stock=True),
        ProductModel(name="Aspirador de Pó Robô Roomba", description="Aspirador robô com mapeamento inteligente, compatível com Alexa e Google Home.", category="Limpeza", brand="iRobot", price=1899.00, original_price=2499.00, image_url="https://m.media-amazon.com/images/I/51d+bwNHcaL._AC_SX679_.jpg", rating=4.7, review_count=231, in_stock=False),
        ProductModel(name="Liquidificador Philips Walita 1000W", description="Liquidificador potente com 5 velocidades, copo de vidro de 2L e função pulsar.", category="Cozinha", brand="Philips", price=299.90, original_price=399.90, image_url="https://m.media-amazon.com/images/I/613LbadctMS._AC_SY879_.jpg", rating=4.3, review_count=78, in_stock=True),
        ProductModel(name="Echo Dot | Smart speaker com Alexa", description="Nosso smart speaker mais popular conta com um design compacto e áudio ainda melhor para proporcionar um som vibrante em todos os ambientes da sua casa.", category="Televisão", brand="Amazon", price=429.90, original_price=560.90, image_url="https://m.media-amazon.com/images/I/71xoR4A6q-L._AC_SX679_.jpg", rating=4.3, review_count=78, in_stock=True),
        ProductModel(name="Cafeteira Nespresso Essenza Mini", description="Cafeteira compacta com sistema de cápsulas, pressão de 19 bar e aquecimento rápido em 25 segundos.", category="Cozinha", brand="Nespresso", price=599.90, original_price=749.90, image_url="https://m.media-amazon.com/images/I/51M3CPlQ6NL._AC_SX679_.jpg", rating=4.8, review_count=512, in_stock=True)
    ]
    db.add_all(products)

    promotions = [
        PromotionModel(title="Semana da Cozinha", description="Até 30% OFF em todos os eletros de cozinha. Renove sua cozinha agora!", discount_percent=30, category="Cozinha", banner_color="#1565C0", active=True, expires_at="31/05/2026"),
        PromotionModel(title="Frete Grátis em TV", description="Todo mês de maio, compras de TV acima de R$1.500 ganham frete grátis.", discount_percent=0, category="Televisão", banner_color="#0D47A1", active=True, expires_at="31/05/2026"),
        PromotionModel(title="Black Friday Antecipada", description="Descontos de até 40% em climatização. Prepare-se para o verão!", discount_percent=40, category="Climatização", banner_color="#1976D2", active=True, expires_at="15/06/2026"),
    ]
    db.add_all(promotions)
    db.commit()
    print("Database seeded!")


@app.get("/products", response_model=List[ProductResponse], tags=["Produtos"])
def list_products(
    category: Optional[str] = None,
    in_stock: Optional[bool] = None,
    search: Optional[str] = Query(default=None, description="Busca por nome ou descrição"),
    min_price: Optional[float] = Query(default=None, gt=0),
    max_price: Optional[float] = Query(default=None, gt=0),
    order_by: Optional[str] = Query(default="id", enum=["id", "price", "rating", "name"]),
    order_dir: Optional[str] = Query(default="asc", enum=["asc", "desc"]),
    page: int = Query(default=1, ge=1),
    page_size: int = Query(default=20, ge=1, le=100),
    db: Session = Depends(get_db)
):
    """lista produtos com filtros, busca, ordenação e paginação."""
    query = db.query(ProductModel)
    if category:
        query = query.filter(ProductModel.category.ilike(f"%{category}%"))
    if in_stock is not None:
        query = query.filter(ProductModel.in_stock == in_stock)
    if search:
        query = query.filter(
            ProductModel.name.ilike(f"%{search}%") |
            ProductModel.description.ilike(f"%{search}%")
        )
    if min_price is not None:
        query = query.filter(ProductModel.price >= min_price)
    if max_price is not None:
        query = query.filter(ProductModel.price <= max_price)
    col = getattr(ProductModel, order_by, ProductModel.id)
    query = query.order_by(col.desc() if order_dir == "desc" else col.asc())
    return query.offset((page - 1) * page_size).limit(page_size).all()


@app.post("/products", response_model=ProductResponse, status_code=201, tags=["Produtos"])
def create_product(product: ProductCreate, db: Session = Depends(get_db)):
    """cria um novo produto."""
    db_product = ProductModel(**product.model_dump())
    db.add(db_product)
    db.commit()
    db.refresh(db_product)
    return db_product


@app.put("/products/{product_id}", response_model=ProductResponse, tags=["Produtos"])
def update_product(product_id: int, product: ProductUpdate, db: Session = Depends(get_db)):
    """atualiza um produto existente."""
    db_product = db.query(ProductModel).filter(ProductModel.id == product_id).first()
    if not db_product:
        raise HTTPException(status_code=404, detail="Produto não encontrado")
    for field, value in product.model_dump(exclude_unset=True).items():
        setattr(db_product, field, value)
    db.commit()
    db.refresh(db_product)
    return db_product


@app.delete("/products/{product_id}", tags=["Produtos"])
def delete_product(product_id: int, db: Session = Depends(get_db)):
    """deleta um produto."""
    db_product = db.query(ProductModel).filter(ProductModel.id == product_id).first()
    if not db_product:
        raise HTTPException(status_code=404, detail="Produto não encontrado")
    db.delete(db_product)
    db.commit()
    return {"message": f"Produto {product_id} removido com sucesso."}


@app.get("/promotions", response_model=List[PromotionResponse], tags=["Promoções"])
def list_promotions(db: Session = Depends(get_db)):
    return db.query(PromotionModel).filter(PromotionModel.active == True).all()


if __name__ == "__main__":
    uvicorn.run("main:app", host="0.0.0.0", port=8000, reload=True)