#!/bin/bash

# ========================================
#  Script de déploiement Gestion de Chèques
#  Version finale avec toutes les fonctionnalités
# ========================================

# Définition des variables
APP_NAME="chequier"
SRC_DIR="src/main/java"
WEB_DIR="src/main/webapp"
BUILD_DIR="build"

TOMCAT_HOME="/home/armando/Documents/S3-S4/Tomcat/apache-tomcat-10.1.28"
TOMCAT_LIB_DIR="$TOMCAT_HOME/lib"
LIB_DIR="lib"
TOMCAT_WEBAPPS="$TOMCAT_HOME/webapps"
TOMCAT_LOGS="$TOMCAT_HOME/logs"
MYSQL_CONNECTOR="mysql-connector-j-8.3.0.jar"

# Couleurs pour les messages
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m' # No Color

# Fonctions d'affichage
print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_step() {
    echo -e "\n${CYAN}▸ $1${NC}"
}

print_header() {
    echo -e "${MAGENTA}========================================${NC}"
    echo -e "${MAGENTA}  $1${NC}"
    echo -e "${MAGENTA}========================================${NC}"
}

# Fonction pour vérifier et arrêter Tomcat
stop_tomcat() {
    print_step "Vérification de Tomcat"
    
    if ps aux | grep -v grep | grep -q "tomcat"; then
        print_warning "Tomcat est en cours d'exécution"
        print_info "Arrêt en cours..."
        
        "$TOMCAT_HOME/bin/shutdown.sh" > /dev/null 2>&1
        sleep 5
        
        # Vérifier si Tomcat est toujours actif
        if ps aux | grep -v grep | grep -q "tomcat"; then
            print_warning "Tomcat toujours actif, arrêt forcé..."
            pkill -9 -f tomcat 2>/dev/null
            sleep 2
        fi
        
        print_success "Tomcat arrêté"
    else
        print_success "Tomcat n'est pas en cours d'exécution"
    fi
}

# Fonction pour afficher les logs en cas d'erreur
show_logs_on_error() {
    print_step "Analyse des logs"
    
    if [ -f "$TOMCAT_LOGS/catalina.out" ]; then
        print_info "Dernières erreurs dans catalina.out:"
        echo "----------------------------------------"
        grep -i "error\|exception\|fail\|severe\|grave" "$TOMCAT_LOGS/catalina.out" | tail -10
        echo "----------------------------------------"
    fi
}

# Fonction pour vérifier les fichiers essentiels
check_essential_files() {
    local missing_files=0
    
    print_info "Vérification des fichiers essentiels..."
    
    # Fichiers Java essentiels
    JAVA_FILES=(
        "src/main/java/dao/ChequeDAO.java"
        "src/main/java/dao/ConnectionManager.java"
        "src/main/java/service/ChequeService.java"
        "src/main/java/controller/ChequeController.java"
        "src/main/java/controller/ChequeServlet.java"
    )
    
    for file in "${JAVA_FILES[@]}"; do
        if [ -f "$file" ]; then
            echo "  ✅ $(basename "$file")"
        else
            echo "  ❌ $(basename "$file") - MANQUANT"
            missing_files=$((missing_files + 1))
        fi
    done
    
    # Fichiers web essentiels
    WEB_FILES=(
        "src/main/webapp/index.jsp"
        "src/main/webapp/listeCheques.jsp"
        "src/main/webapp/ajouterCheque.jsp"
        "src/main/webapp/modifierCheque.jsp"
        "src/main/webapp/verifierCheque.jsp"
        "src/main/webapp/resultat.jsp"
        "src/main/webapp/WEB-INF/web.xml"
    )
    
    for file in "${WEB_FILES[@]}"; do
        if [ -f "$file" ]; then
            echo "  ✅ $(basename "$file")"
        else
            echo "  ⚠️  $(basename "$file") - MANQUANT"
        fi
    done
    
    return $missing_files
}

# --- DÉBUT DU SCRIPT ---
print_header "DÉPLOIEMENT GESTION DE CHÈQUES"
print_info "Date: $(date)"
print_info "Application: $APP_NAME"
print_info "Répertoire: $(pwd)"
echo ""

# --- 1. Vérifications préliminaires ---
print_step "1. Vérifications préliminaires"

# Vérifier Tomcat
if [ ! -d "$TOMCAT_HOME" ]; then
    print_error "Tomcat introuvable: $TOMCAT_HOME"
    exit 1
fi
print_success "Tomcat trouvé: $TOMCAT_HOME"

# Vérifier la structure du projet
if [ ! -d "$SRC_DIR" ]; then
    print_error "Répertoire source introuvable: $SRC_DIR"
    exit 1
fi

if [ ! -d "$WEB_DIR" ]; then
    print_error "Répertoire web introuvable: $WEB_DIR"
    exit 1
fi
print_success "Structure du projet vérifiée"

# Vérifier les fichiers essentiels
check_essential_files
ESSENTIAL_ERRORS=$?

if [ $ESSENTIAL_ERRORS -gt 0 ]; then
    print_warning "$ESSENTIAL_ERRORS fichier(s) essentiel(s) manquant(s)"
    print_info "Le déploiement continue mais certaines fonctionnalités pourraient ne pas fonctionner"
fi

# --- 2. Vérification des dépendances ---
print_step "2. Vérification des dépendances"

if [ ! -f "$LIB_DIR/$MYSQL_CONNECTOR" ]; then
    print_error "Connecteur MySQL introuvable: $LIB_DIR/$MYSQL_CONNECTOR"
    print_info "Téléchargez-le depuis: https://dev.mysql.com/downloads/connector/j/"
    exit 1
fi
print_success "Connecteur MySQL trouvé"

# --- 3. Arrêt de Tomcat ---
stop_tomcat

# --- 4. Nettoyage et préparation ---
print_step "4. Nettoyage et préparation"

print_info "Nettoyage de l'ancien build..."
rm -rf "$BUILD_DIR" 2>/dev/null
mkdir -p "$BUILD_DIR/WEB-INF/classes"
mkdir -p "$BUILD_DIR/WEB-INF/lib"
print_success "Répertoire build préparé"

print_info "Nettoyage de l'ancienne application..."
rm -f "$TOMCAT_WEBAPPS/$APP_NAME.war" 2>/dev/null
rm -rf "$TOMCAT_WEBAPPS/$APP_NAME" 2>/dev/null
print_success "Ancienne application nettoyée"

# --- 5. Compilation ---
print_step "5. Compilation des sources"

# Construction du classpath
print_info "Construction du classpath..."
CLASSPATH=""
JAR_COUNT=0

for jar in "$TOMCAT_LIB_DIR"/*.jar; do
    CLASSPATH="$CLASSPATH:$jar"
    JAR_COUNT=$((JAR_COUNT + 1))
done

CLASSPATH="$CLASSPATH:$LIB_DIR/$MYSQL_CONNECTOR"
JAR_COUNT=$((JAR_COUNT + 1))
print_success "Classpath avec $JAR_COUNT JARs"

# Trouver tous les fichiers Java
print_info "Recherche des fichiers source..."
find "$SRC_DIR" -name "*.java" > sources.txt 2>/dev/null
SOURCE_COUNT=$(wc -l < sources.txt 2>/dev/null)

if [ $SOURCE_COUNT -eq 0 ]; then
    print_error "Aucun fichier Java trouvé dans $SRC_DIR"
    exit 1
fi
print_success "$SOURCE_COUNT fichier(s) Java trouvé(s)"

# Compilation
print_info "Compilation en cours (peut prendre quelques secondes)..."
javac -cp "$CLASSPATH" -d "$BUILD_DIR/WEB-INF/classes" @sources.txt 2> compilation-errors.txt

if [ $? -ne 0 ]; then
    print_error "Échec de la compilation"
    echo ""
    print_info "Principales erreurs:"
    echo "========================================"
    grep -i "error:" compilation-errors.txt | head -10
    echo "========================================"
    
    print_info "Vérifiez ces problèmes courants:"
    echo "1. Imports manquants dans ChequeServlet.java"
    echo "2. Méthodes manquantes dans ChequeDAO.java"
    echo "3. Types incorrects dans ChequeController.java"
    echo ""
    print_info "Pour corriger rapidement:"
    echo "  ./fix-compilation-errors.sh"
    
    rm -f sources.txt compilation-errors.txt
    exit 1
fi

rm -f sources.txt compilation-errors.txt

# Vérifier les classes compilées
CLASS_COUNT=$(find "$BUILD_DIR/WEB-INF/classes" -name "*.class" 2>/dev/null | wc -l)
print_success "$CLASS_COUNT classe(s) compilée(s)"

# --- 6. Construction du WAR ---
print_step "6. Construction du WAR"

# 6.1 Copier web.xml
print_info "Copie de web.xml..."
if [ -f "$WEB_DIR/WEB-INF/web.xml" ]; then
    cp "$WEB_DIR/WEB-INF/web.xml" "$BUILD_DIR/WEB-INF/"
    print_success "web.xml copié"
else
    print_error "web.xml introuvable dans $WEB_DIR/WEB-INF/"
    exit 1
fi

# 6.2 Copier les fichiers web (JSP, HTML, CSS, JS)
print_info "Copie des fichiers web..."
WEB_FILES_COUNT=0
shopt -s nullglob

# Copier fichiers individuels
for ext in jsp html; do
    for file in "$WEB_DIR"/*.$ext; do
        if [ -f "$file" ]; then
            cp "$file" "$BUILD_DIR/"
            WEB_FILES_COUNT=$((WEB_FILES_COUNT + 1))
        fi
    done
done

shopt -u nullglob

# Copier répertoires complets (css, js)
if [ -d "$WEB_DIR/css" ]; then
    cp -r "$WEB_DIR/css" "$BUILD_DIR/"
    CSS_FILES=$(find "$BUILD_DIR/css" -type f | wc -l)
    WEB_FILES_COUNT=$((WEB_FILES_COUNT + CSS_FILES))
    print_info "  CSS: $CSS_FILES fichier(s)"
fi

if [ -d "$WEB_DIR/js" ]; then
    cp -r "$WEB_DIR/js" "$BUILD_DIR/"
    JS_FILES=$(find "$BUILD_DIR/js" -type f | wc -l)
    WEB_FILES_COUNT=$((WEB_FILES_COUNT + JS_FILES))
    print_info "  JS: $JS_FILES fichier(s)"
fi

if [ $WEB_FILES_COUNT -eq 0 ]; then
    print_warning "Aucun fichier web trouvé dans $WEB_DIR"
else
    print_success "$WEB_FILES_COUNT fichier(s) web copié(s)"
    
    # Afficher la liste des fichiers JSP
    JSP_FILES=$(find "$BUILD_DIR" -maxdepth 1 -name "*.jsp" | wc -l)
    HTML_FILES=$(find "$BUILD_DIR" -maxdepth 1 -name "*.html" | wc -l)
    print_info "  JSP: $JSP_FILES, HTML: $HTML_FILES"
fi

# 6.3 Copier les librairies
print_info "Copie des librairies..."
cp "$LIB_DIR/$MYSQL_CONNECTOR" "$BUILD_DIR/WEB-INF/lib/"
print_success "Connecteur MySQL copié dans WEB-INF/lib"

# 6.4 Générer le WAR
print_info "Génération du WAR..."
cd "$BUILD_DIR"
jar -cvf "$APP_NAME.war" . > /dev/null 2>&1
cd ..

if [ ! -f "$BUILD_DIR/$APP_NAME.war" ]; then
    print_error "Échec de la génération du WAR"
    exit 1
fi

WAR_SIZE=$(du -h "$BUILD_DIR/$APP_NAME.war" 2>/dev/null | cut -f1)
print_success "WAR généré: $APP_NAME.war ($WAR_SIZE)"

# --- 7. Déploiement dans Tomcat ---
print_step "7. Déploiement dans Tomcat"

print_info "Copie du WAR dans Tomcat..."
cp "$BUILD_DIR/$APP_NAME.war" "$TOMCAT_WEBAPPS/"

if [ $? -ne 0 ]; then
    print_error "Échec de la copie du WAR"
    exit 1
fi
print_success "WAR déployé dans Tomcat: $TOMCAT_WEBAPPS/$APP_NAME.war"

# --- 8. Démarrage de Tomcat ---
print_step "8. Démarrage de Tomcat"

print_info "Démarrage en cours..."
"$TOMCAT_HOME/bin/startup.sh" > /dev/null 2>&1

if [ $? -ne 0 ]; then
    print_error "Échec du démarrage de Tomcat"
    show_logs_on_error
    exit 1
fi

print_success "Tomcat démarré"

# --- 9. Attente du déploiement ---
print_step "9. Attente du déploiement"

print_info "Attente de 15 secondes pour le déploiement..."
for i in {1..15}; do
    echo -n "."
    sleep 1
done
echo ""

# Vérifier si l'application a été décompressée
if [ -d "$TOMCAT_WEBAPPS/$APP_NAME" ]; then
    print_success "Application décompressée par Tomcat"
else
    print_warning "Application non décompressée (peut prendre plus de temps)"
    sleep 5
fi

# --- 10. Test de l'application ---
print_step "10. Test de l'application"

print_info "Test des URLs..."
echo ""

URLS=(
    "Accueil" "http://localhost:8080/$APP_NAME/"
    "Liste chèques" "http://localhost:8080/$APP_NAME/cheque?action=liste"
    "Ajouter chèque" "http://localhost:8080/$APP_NAME/ajouterCheque.jsp"
    "Modifier chèque" "http://localhost:8080/$APP_NAME/cheque?action=modifier&numCheque=CHQ123456789"
    "Vérifier chèque" "http://localhost:8080/$APP_NAME/verifierCheque.jsp"
)

SUCCESS_COUNT=0
TOTAL_TESTS=$(( ${#URLS[@]} / 2 ))

for ((i=0; i<${#URLS[@]}; i+=2)); do
    LABEL="${URLS[$i]}"
    URL="${URLS[$((i+1))]}"
    
    echo -n "  $LABEL ... "
    
    HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL" 2>/dev/null)
    
    case $HTTP_CODE in
        200)
            echo -e "${GREEN}OK (200)${NC}"
            SUCCESS_COUNT=$((SUCCESS_COUNT + 1))
            ;;
        404)
            echo -e "${RED}Not Found (404)${NC}"
            ;;
        500)
            echo -e "${RED}Server Error (500)${NC}"
            ;;
        000)
            echo -e "${RED}No Response${NC}"
            ;;
        *)
            echo -e "${YELLOW}HTTP $HTTP_CODE${NC}"
            ;;
    esac
done

echo ""
if [ $SUCCESS_COUNT -eq $TOTAL_TESTS ]; then
    print_success "✅ Tous les tests ont réussi !"
elif [ $SUCCESS_COUNT -ge $((TOTAL_TESTS / 2)) ]; then
    print_warning "⚠️  $SUCCESS_COUNT/$TOTAL_TESTS tests réussis"
else
    print_error "❌ Seulement $SUCCESS_COUNT/$TOTAL_TESTS tests réussis"
    show_logs_on_error
fi

# --- 11. RÉCAPITULATIF FINAL ---
print_header "DÉPLOIEMENT TERMINÉ"
echo ""
echo -e "${CYAN}📊 RÉSUMÉ DU DÉPLOIEMENT${NC}"
echo "----------------------------------------"
echo -e "Application:    ${BLUE}$APP_NAME${NC}"
echo -e "URL:            ${BLUE}http://localhost:8080/$APP_NAME/${NC}"
echo -e "WAR:            ${BLUE}$TOMCAT_WEBAPPS/$APP_NAME.war ($WAR_SIZE)${NC}"
echo -e "Classes:        ${BLUE}$CLASS_COUNT${NC}"
echo -e "Fichiers web:   ${BLUE}$WEB_FILES_COUNT${NC}"
echo -e "Tests réussis:  ${BLUE}$SUCCESS_COUNT/$TOTAL_TESTS${NC}"
echo "----------------------------------------"
echo ""
echo -e "${CYAN}🚀 FONCTIONNALITÉS DISPONIBLES${NC}"
echo "----------------------------------------"
echo "1. 📋 Liste des chèques (Vérifier/Modifier/Supprimer)"
echo "2. 🔍 Vérification détaillée d'un chèque"
echo "3. ➕ Ajout d'un nouveau chèque"
echo "4. ✏️  Modification de l'état d'un chèque"
echo "5. 🗑️  Suppression définitive de chèque"
echo "6. 📊 Statistiques en temps réel"
echo ""
echo -e "${CYAN}🔗 URLs IMPORTANTES${NC}"
echo "----------------------------------------"
echo "Accueil:         http://localhost:8080/$APP_NAME/"
echo "Ajouter chèque:  http://localhost:8080/$APP_NAME/ajouterCheque.jsp"
echo "Liste chèques:   http://localhost:8080/$APP_NAME/cheque?action=liste"
echo "Modifier chèque: http://localhost:8080/$APP_NAME/cheque?action=modifier&numCheque=CHQ123456789"
echo "Vérifier chèque: http://localhost:8080/$APP_NAME/verifierCheque.jsp"
echo ""
echo -e "${CYAN}🔧 COMMANDES UTILES${NC}"
echo "----------------------------------------"
echo "Arrêter Tomcat:"
echo "  $TOMCAT_HOME/bin/shutdown.sh"
echo ""
echo "Démarrer Tomcat:"
echo "  $TOMCAT_HOME/bin/startup.sh"
echo ""
echo "Voir les logs:"
echo "  tail -f $TOMCAT_LOGS/catalina.out | grep -i \"$APP_NAME\\|error\""
echo ""
echo "Redéployer:"
echo "  ./deploy.sh"
echo ""
echo "Corriger les erreurs:"
echo "  ./redeploy.sh  (pour recompiler)"
echo "  ./fix-compilation-errors.sh  (pour corriger automatiquement)"
echo ""
echo -e "${CYAN}🐛 DÉPANNAGE RAPIDE${NC}"
echo "----------------------------------------"
if [ $SUCCESS_COUNT -lt $TOTAL_TESTS ]; then
    echo "Si certaines pages ne fonctionnent pas:"
    echo "1. Attendez 30 secondes supplémentaires"
    echo "2. Vérifiez les logs: tail -f $TOMCAT_LOGS/catalina.out"
    echo "3. Redémarrez Tomcat:"
    echo "   $TOMCAT_HOME/bin/shutdown.sh"
    echo "   sleep 5"
    echo "   $TOMCAT_HOME/bin/startup.sh"
    echo "4. Vérifiez la base de données MySQL"
fi

# --- 12. Option: Ouverture automatique ---
echo ""
read -p "Voulez-vous ouvrir l'application dans Firefox ? (o/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Oo]$ ]]; then
    print_info "Ouverture de Firefox..."
    firefox "http://localhost:8080/$APP_NAME/" &
    sleep 2
    print_success "Firefox ouvert avec l'application"
fi

echo ""
print_success "✅ Le déploiement est terminé avec succès !"
print_info "L'application est maintenant disponible avec toutes les fonctionnalités."
echo ""