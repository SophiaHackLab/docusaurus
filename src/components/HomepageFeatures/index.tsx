import type {ReactNode} from 'react';
import clsx from 'clsx';
import Heading from '@theme/Heading';
import styles from './styles.module.css';

type FeatureItem = {
  title: string;
  icon: string;
  description: ReactNode;
};

const FeatureList: FeatureItem[] = [
  {
    title: 'Espace collaboratif',
    icon: '◆',
    description: (
      <>
        Un environnement physique et numérique où convergent des esprits diversifiés.
        Ingénieurs, artistes, scientifiques et entrepreneurs travaillent ensemble
        sur des projets significatifs.
      </>
    ),
  },
  {
    title: 'Savoir ouvert',
    icon: '◇',
    description: (
      <>
        Partage libre d'expertise, d'outils et de ressources. Construction d'une communauté
        où l'apprentissage est continu et où le savoir circule sans barrières.
      </>
    ),
  },
  {
    title: 'Culture expérimentale',
    icon: '◈',
    description: (
      <>
        Un espace dédié à l'expérimentation, au prototypage et au dépassement des limites.
        Où l'échec est apprentissage et l'innovation est encouragée.
      </>
    ),
  },
];

function Feature({title, icon, description}: FeatureItem) {
  return (
    <div className={clsx('col col--4')}>
      <div className={styles.featureIcon}>
        <span className={styles.iconGlyph}>{icon}</span>
      </div>
      <div className={styles.featureContent}>
        <Heading as="h3" className={styles.featureTitle}>{title}</Heading>
        <p className={styles.featureDescription}>{description}</p>
      </div>
    </div>
  );
}

export default function HomepageFeatures(): ReactNode {
  return (
    <section className={styles.features}>
      <div className="container">
        <div className="row">
          {FeatureList.map((props, idx) => (
            <Feature key={idx} {...props} />
          ))}
        </div>
      </div>
    </section>
  );
}
