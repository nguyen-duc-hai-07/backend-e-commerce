package org.oplearn.project.repository;

import org.oplearn.project.entity.Product;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;
import java.util.Optional;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {
  Optional<Product> findByIdAndIsDeletedFalse(Long id);

  boolean existsByIdAndIsDeletedFalse(Long id);

  boolean existsByNameAndIsDeletedFalse(String name);

  boolean existsByNameAndIdNotAndIsDeletedFalse(String name, Long id);

  @Modifying
  @Query("UPDATE Product p SET p.isDeleted = true WHERE p.id = :id AND p.isDeleted = false")
  void softDeleteById(@Param("id") Long id);

  Page<Product> findAllByIsDeletedFalse(Pageable pageable);

  @Query("""
    SELECT p FROM Product p
    WHERE p.isDeleted = false
    AND p.categoryId = :categoryId
    """)
  Page<Product> findByCategoryId(@Param("categoryId") Long categoryId, Pageable pageable);

  @Query(value = """
        SELECT p.id AS "id",
               p.name AS "name",
               p.description AS "description",
               p.category_id AS "categoryId",
               p.thumbnail_url AS "thumbnailUrl",
               p.average_rating AS "averageRating",
               p.review_count AS "reviewCount",
               p.min_price AS "minPrice",
               p.sold_count AS "soldCount",
               p.is_deleted AS "isDeleted",
               p.created_by AS "createdBy",
               p.created_at AS "createdAt",
               p.updated_at AS "updatedAt"
        FROM products p
        WHERE p.is_deleted = false
          AND (CAST(:categoryId AS bigint) IS NULL OR p.category_id = CAST(:categoryId AS bigint))
          AND (
            CAST(:keyword AS text) IS NULL
            OR p.search_vec @@ websearch_to_tsquery('simple', f_unaccent(CAST(:keyword AS text)))
            OR f_unaccent(lower(p.name)) LIKE '%' || f_unaccent(lower(CAST(:keyword AS text))) || '%'
          )
        ORDER BY
          CASE WHEN CAST(:sortBy AS text) = 'min_price' AND CAST(:direction AS text) = 'ASC' THEN p.min_price END ASC,
          CASE WHEN CAST(:sortBy AS text) = 'min_price' AND CAST(:direction AS text) = 'DESC' THEN p.min_price END DESC,
          CASE WHEN CAST(:sortBy AS text) = 'sold_count' AND CAST(:direction AS text) = 'ASC' THEN p.sold_count END ASC,
          CASE WHEN CAST(:sortBy AS text) = 'sold_count' AND CAST(:direction AS text) = 'DESC' THEN p.sold_count END DESC,
          CASE WHEN CAST(:sortBy AS text) = 'average_rating' AND CAST(:direction AS text) = 'ASC' THEN p.average_rating END ASC,
          CASE WHEN CAST(:sortBy AS text) = 'average_rating' AND CAST(:direction AS text) = 'DESC' THEN p.average_rating END DESC,
          (CAST(:keyword AS text) IS NOT NULL AND f_unaccent(lower(p.name)) = f_unaccent(lower(CAST(:keyword AS text)))) DESC,
          (CAST(:keyword AS text) IS NOT NULL AND f_unaccent(lower(p.name)) LIKE f_unaccent(lower(CAST(:keyword AS text))) || '%') DESC,
          (CAST(:keyword AS text) IS NOT NULL AND f_unaccent(lower(p.name)) LIKE '%' || f_unaccent(lower(CAST(:keyword AS text))) || '%') DESC,
          (CAST(:keyword AS text) IS NOT NULL AND p.search_vec @@ phraseto_tsquery('simple', f_unaccent(CAST(:keyword AS text)))) DESC,
          ts_rank(p.search_vec, websearch_to_tsquery('simple', f_unaccent(COALESCE(CAST(:keyword AS text), '')))) DESC,
          CASE WHEN CAST(:sortBy AS text) = 'created_at' AND CAST(:direction AS text) = 'ASC' THEN p.created_at END ASC,
          CASE WHEN CAST(:sortBy AS text) = 'created_at' AND CAST(:direction AS text) = 'DESC' THEN p.created_at END DESC,
          p.id DESC
    """,
    countQuery = """
        SELECT count(*)
        FROM products p
        WHERE p.is_deleted = false
          AND (CAST(:categoryId AS bigint) IS NULL OR p.category_id = CAST(:categoryId AS bigint))
          AND (CAST(:sortBy AS text) IS NULL OR CAST(:sortBy AS text) IS NOT NULL)
          AND (CAST(:direction AS text) IS NULL OR CAST(:direction AS text) IS NOT NULL)
          AND (
            CAST(:keyword AS text) IS NULL
            OR p.search_vec @@ websearch_to_tsquery('simple', f_unaccent(CAST(:keyword AS text)))
            OR f_unaccent(lower(p.name)) LIKE '%' || f_unaccent(lower(CAST(:keyword AS text))) || '%'
          )
    """,
    nativeQuery = true)
  Page<ProductSearchRow> search(
      @Param("keyword") String keyword,
      @Param("categoryId") Long categoryId,
      @Param("sortBy") String sortBy,
      @Param("direction") String direction,
      Pageable pageable);

  interface ProductSearchRow {
    Long getId();
    String getName();
    String getDescription();
    Long getCategoryId();
    String getThumbnailUrl();
    BigDecimal getAverageRating();
    Integer getReviewCount();
    BigDecimal getMinPrice();
    Integer getSoldCount();
    Boolean getIsDeleted();
    String getCreatedBy();
    Instant getCreatedAt();
    Instant getUpdatedAt();
  }

  @Query(value = "SELECT id FROM products TABLESAMPLE SYSTEM (10) WHERE is_deleted = false AND created_at >= :since  LIMIT :n", nativeQuery = true)
  List<Long> findFastRandomIds(@Param("since") Instant since, @Param("n") int n);

  @Query(value = "SELECT id FROM products WHERE is_deleted = false AND created_at >= :since  ORDER BY random() LIMIT :n", nativeQuery = true)
  List<Long> findRandomIds(@Param("since") Instant since, @Param("n") int n);

  @Query("""
    SELECT p FROM Product p
    WHERE p.id IN :ids
    """)
  List<Product> findByIds(@Param("ids") List<Long> ids);

  @Modifying
  @Query("UPDATE Product p SET p.minPrice = :minPrice WHERE p.id = :id AND p.isDeleted = false")
  void updateMinPrice(@Param("id") Long id, @Param("minPrice") BigDecimal minPrice);

  @Modifying
  @Query("UPDATE Product p SET p.soldCount = p.soldCount + :quantity WHERE p.id = :id AND p.isDeleted = false")
  void increaseSoldCount(@Param("id") Long id, @Param("quantity") int quantity);

  @Modifying
  @Query("UPDATE Product p SET p.averageRating = :averageRating WHERE p.id = :id AND p.isDeleted = false")
  void updateAverageRating(@Param("id") Long id, @Param("averageRating") BigDecimal averageRating);

  @Modifying
  @Query("UPDATE Product p SET p.reviewCount = :reviewCount WHERE p.id = :id AND p.isDeleted = false")
  void updateReviewCount(@Param("id") Long id, @Param("reviewCount") int reviewCount);
}
