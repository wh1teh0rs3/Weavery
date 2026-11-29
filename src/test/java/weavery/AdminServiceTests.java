package weavery;

import org.junit.jupiter.api.Test;
import org.springframework.test.util.ReflectionTestUtils;
import weavery.dto.AdminVariantForm;
import weavery.model.Product;
import weavery.model.ProductVariant;
import weavery.model.WarehouseInventory;
import weavery.repository.*;
import weavery.service.AdminService;

import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.Mockito.*;

public class AdminServiceTests {

    private final OrderRepository orders = mock(OrderRepository.class);
    private final WarehouseInventoryRepository inventory =
            mock(WarehouseInventoryRepository.class);
    private final ProductRepository products = mock(ProductRepository.class);
    private final CategoriesRepository categories =
            mock(CategoriesRepository.class);
    private final ProductVariantRepository variants =
            mock(ProductVariantRepository.class);

    private final AdminService service = new AdminService(
            orders, inventory, products, categories, variants);

    @Test
    void duplicateSkuCannotCreateVariant() {
        Product product = new Product();
        AdminVariantForm form = new AdminVariantForm();
        form.setSku("OXF-NV-M");

        when(products.findById(1)).thenReturn(Optional.of(product));
        when(variants.existsBySku("OXF-NV-M")).thenReturn(true);

        assertThatThrownBy(() -> service.createVariant(1, form))
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessage("SKU already exists");

        verify(variants, never()).save(any(ProductVariant.class));
        verifyNoInteractions(inventory);
    }

    @Test
    void creatingVariantAlsoCreatesItsInventory() {
        Product product = new Product();
        AdminVariantForm form = new AdminVariantForm();
        form.setSize("M");
        form.setColor("Navy");
        form.setSku("OXF-NV-M");
        form.setQuantityAvailable(10);
        form.setMinimumStock(3);

        when(products.findById(1)).thenReturn(Optional.of(product));
        when(variants.existsBySku(form.getSku())).thenReturn(false);
        when(variants.save(any(ProductVariant.class)))
                .thenAnswer(invocation -> invocation.getArgument(0));

        service.createVariant(1, form);

        var variantCaptor =
                org.mockito.ArgumentCaptor.forClass(ProductVariant.class);
        var inventoryCaptor =
                org.mockito.ArgumentCaptor.forClass(WarehouseInventory.class);

        verify(variants).save(variantCaptor.capture());
        verify(inventory).save(inventoryCaptor.capture());

        ProductVariant savedVariant = variantCaptor.getValue();
        WarehouseInventory savedInventory = inventoryCaptor.getValue();

        assertThat(savedVariant.getProduct()).isSameAs(product);
        assertThat(savedVariant.getSize()).isEqualTo("M");
        assertThat(savedVariant.getColor()).isEqualTo("Navy");
        assertThat(savedVariant.getSku()).isEqualTo("OXF-NV-M");

        assertThat(savedInventory.getProductVariant()).isSameAs(savedVariant);
        assertThat(savedInventory.getQuantityAvailable()).isEqualTo(10);
        assertThat(savedInventory.getMinimumStock()).isEqualTo(3);
    }

    @Test
    void updatingVariantReplacesStockWithEnteredQuantity() {
        Product product = new Product();
        ReflectionTestUtils.setField(product, "productId", 1);

        ProductVariant variant = new ProductVariant();
        ReflectionTestUtils.setField(variant, "productVariantId", 10);
        variant.setProduct(product);

        WarehouseInventory stock = new WarehouseInventory();
        stock.setProductVariant(variant);
        stock.setQuantityAvailable(10);
        stock.setMinimumStock(3);

        AdminVariantForm form = new AdminVariantForm();
        form.setSize("L");
        form.setColor("Blue");
        form.setSku("OXF-BL-L");
        form.setQuantityAvailable(4);
        form.setMinimumStock(2);

        when(variants.findById(10)).thenReturn(Optional.of(variant));
        when(variants.existsBySkuAndProductVariantIdNot(form.getSku(), 10))
                .thenReturn(false);
        when(inventory.findByProductVariant_ProductVariantId(10))
                .thenReturn(Optional.of(stock));

        service.updateVariant(1, 10, form);

        assertThat(variant.getSize()).isEqualTo("L");
        assertThat(variant.getColor()).isEqualTo("Blue");
        assertThat(variant.getSku()).isEqualTo("OXF-BL-L");
        assertThat(stock.getQuantityAvailable()).isEqualTo(4);
        assertThat(stock.getMinimumStock()).isEqualTo(2);

        verify(variants).save(variant);
        verify(inventory).save(stock);
    }

    @Test
    void deactivatingProductPreservesTheRecord() {
        Product product = new Product();
        product.setActive(true);

        when(products.findById(1)).thenReturn(Optional.of(product));

        service.deactivateProduct(1);

        assertThat(product.getActive()).isFalse();
        verify(products).save(product);
        verify(products, never()).delete(any(Product.class));
        verify(products, never()).deleteById(anyInt());
    }
}