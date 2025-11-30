package vn.pad.laptopshop.repository;

import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import vn.pad.laptopshop.domain.Product;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {
    Page<Product> findAll(Pageable page);

    Page<Product> findByNameContainingIgnoreCase(String keyword, Pageable pageable);

    Page<Product> findByPriceBetween(Long minPrice, Long maxPrice, Pageable pageable);

    Page<Product> findByFactory(String factory, Pageable pageable);

    Page<Product> findByTarget(String target, Pageable pageable);

    Page<Product> findByNameContainingIgnoreCaseAndPriceBetweenAndFactory(String keyword, String target,
            String priceRange, String factory, Pageable pageable);

    @Query("SELECT SUM(p.sold) FROM Product p WHERE p.sold > 0")
    Long sumTotalSold();

    @Query("SELECT p.factory, SUM(p.sold * p.price) FROM Product p GROUP BY p.factory")
    List<Object[]> getRevenueByFactory();

    @Query("SELECT p.factory, COUNT(p.id) FROM Product p GROUP BY p.factory")
    List<Object[]> getProductCountByFactory();
}